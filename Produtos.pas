unit Produtos;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, DBCtrls, Grids, DBGrids, ExtCtrls, StdCtrls, ADODB;

type
  TfmProdutos = class(TForm)
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    DBGrid2: TDBGrid;
    Nav: TDBNavigator;
    Panel4: TPanel;
    dsProdutos: TDataSource;
    dsProdMaterial: TDataSource;
    adProdutoMaterial: TADODataSet;
    adProdutoMaterialCodigo: TAutoIncField;
    adProdutoMaterialCodProduto: TIntegerField;
    adProdutoMaterialCodMaterial: TIntegerField;
    adProdutoMaterialMaterial: TStringField;
    adProdutoMaterialValorUnitario: TBCDField;
    adProdutoMaterialQuantidade: TFloatField;
    adProdutoMaterialValorTotal: TBCDField;
    adProdutos: TADODataSet;
    adMaterial: TADODataSet;
    adMaterialCodigo: TAutoIncField;
    adMaterialDescricao: TWideStringField;
    adMaterialUnidadeDescricao: TStringField;
    adMaterialValorUnitario: TBCDField;
    adMaterialUnidade: TIntegerField;
    DBText1: TDBText;
    DataSource3: TDataSource;
    TotalProduto: TADODataSet;
    TotalProdutoTotalGeral: TBCDField;
    Button1: TButton;
    qyAtualizacaoSoma: TADOQuery;
    btAtualizar: TButton;
    adProdutosID: TAutoIncField;
    adProdutosTitulo: TWideStringField;
    lsProdutos: TDBLookupListBox;
    Label1: TLabel;
    qySqlServer: TADOQuery;
    lbAguarde: TLabel;
    procedure adProdutoMaterialCodMaterialChange(Sender: TField);
    procedure adProdutoMaterialValorUnitarioChange(Sender: TField);
    procedure adProdutoMaterialQuantidadeChange(Sender: TField);
    procedure adProdutoMaterialAfterPost(DataSet: TDataSet);
    procedure Button1Click(Sender: TObject);
    procedure lsProdutosClick(Sender: TObject);
    procedure adProdutoMaterialBeforePost(DataSet: TDataSet);
    procedure DBGrid2Exit(Sender: TObject);
    procedure btAtualizarClick(Sender: TObject);
  private
    procedure AtualizaTotal;
    procedure AtualizaTotalGeral;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  fmProdutos: TfmProdutos;

implementation

uses Dados, Script;

{$R *.dfm}

procedure TfmProdutos.adProdutoMaterialCodMaterialChange(Sender: TField);
begin
  adProdutoMaterialValorUnitario.Value := adMaterialValorUnitario.Value;
end;

procedure TfmProdutos.AtualizaTotal;
begin
  adProdutoMaterialValorTotal.Value := adProdutoMaterialValorUnitario.AsFloat * adProdutoMaterialQuantidade.AsFloat;
end;

procedure TfmProdutos.AtualizaTotalGeral;
begin
  TotalProduto.Close;
  TotalProduto.Parameters[0].Value := adProdutosID.AsInteger;
  TotalProduto.Open;
end;

procedure TfmProdutos.adProdutoMaterialValorUnitarioChange(Sender: TField);
begin
  AtualizaTotal;
end;

procedure TfmProdutos.adProdutoMaterialQuantidadeChange(Sender: TField);
begin
  AtualizaTotal;
end;

procedure TfmProdutos.adProdutoMaterialAfterPost(DataSet: TDataSet);
begin
  AtualizaTotalGeral;
end;

procedure TfmProdutos.Button1Click(Sender: TObject);
var
  Valor: String;
  Codigo: String;
begin
  fmScript := TfmScript.Create(Self);
  try
    adProdutos.First;
    while not (adProdutos.Eof) do
    begin
      qyAtualizacaoSoma.Close;
      qyAtualizacaoSoma.SQL.Clear;
      qyAtualizacaoSoma.SQL.Add('SELECT SUM(VALORTOTAL) FROM PRODUTOMATERIAL WHERE CODPRODUTO = ' + IntToStr(adProdutosID.AsInteger));
      qyAtualizacaoSoma.Open;
      Valor := StringReplace(FormatFloat('##,###,###,##0.00', qyAtualizacaoSoma.Fields[0].AsFloat), ',', '.', [rfReplaceAll]);
      Codigo := IntToStr(adProdutosID.AsInteger);
      fmScript.Memo1.Lines.Add('UPDATE TRANSACOESPRODUTOS SET PRODCUSTO = ' + Valor + ' WHERE PRODID = ' + Codigo + ';');
      qyAtualizacaoSoma.Close;
      adProdutos.Next;
    end;
    fmScript.ShowModal;
  finally
    fmScript.Free;
  end;
end;

procedure TfmProdutos.lsProdutosClick(Sender: TObject);
begin
  adProdutoMaterial.Close;
  adProdutoMaterial.Parameters[0].Value := lsProdutos.KeyValue;
  adProdutoMaterial.Open;
  AtualizaTotalGeral;
end;

procedure TfmProdutos.adProdutoMaterialBeforePost(DataSet: TDataSet);
begin
  adProdutoMaterialCodProduto.Value := lsProdutos.KeyValue;
end;

procedure TfmProdutos.DBGrid2Exit(Sender: TObject);
begin
  if (adProdutoMaterial.State in [dsInsert, dsEdit]) then
    adProdutoMaterial.Post;
end;

procedure TfmProdutos.btAtualizarClick(Sender: TObject);
var
  Valor, Codigo: String;
  i: Integer;
begin
  btAtualizar.Enabled := False;
  lbAguarde.Visible := True;
  Screen.Cursor := crHourGlass;
  try
    adProdutos.First;
    i := 0;
    while not (adProdutos.Eof) do
    begin
      lbAguarde.Caption := 'Aguarde, ' + adProdutosTitulo.Value + '...';
      lbAguarde.Refresh;
      qyAtualizacaoSoma.Close;
      qyAtualizacaoSoma.SQL.Clear;
      qyAtualizacaoSoma.SQL.Add('SELECT SUM(VALORTOTAL) FROM PRODUTOMATERIAL WHERE CODPRODUTO = ' + IntToStr(adProdutosID.AsInteger));
      qyAtualizacaoSoma.Open;
      Valor := StringReplace(FormatFloat('##,###,###,##0.00', qyAtualizacaoSoma.Fields[0].AsFloat), ',', '.', [rfReplaceAll]);
      Codigo := IntToStr(adProdutosID.AsInteger);
      qySqlServer.Close;
      qySqlServer.SQL.Clear;
      qySqlServer.SQL.Add('UPDATE PRODUTOS SET CUSTO = ' + Valor + ' WHERE ID = ' + Codigo);
      i := i + qySqlServer.ExecSQL;
      qyAtualizacaoSoma.Close;
      adProdutos.Next;
    end;
    adProdutos.First;
    if (i > 0) then
      ShowMessage(IntToStr(i) + ' registro(s) foi(ram) atualizado(s)!')
    else
      ShowMessage('Nenhum registro foi atualizado!');
  finally
    btAtualizar.Enabled := True;
    lbAguarde.Visible := False;
    Screen.Cursor := crDefault;
  end;
end;

end.
