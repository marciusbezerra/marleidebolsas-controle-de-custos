unit Main;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls;

type
  TfrmMain = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
  private
    { Private declaratios }
  public
    { Public declarations }
  end;

var
  frmMain: TfrmMain;

implementation

uses Unidades, Material, Produtos, Dados;

{$R *.dfm}

procedure TfrmMain.Button1Click(Sender: TObject);
begin
  with TfmUnidade.Create(Self) do
  try
    dmDados.adUnidades.Open;
    ShowModal;
  finally
    dmDados.adUnidades.Close;
    Free;
  end;
end;

procedure TfrmMain.Button2Click(Sender: TObject);
begin
  with TfmMaterial.Create(Self) do
  try
    dmDados.adUnidades.Open;
    dmDados.adMaterial.Open;
    ShowModal;
  finally
    dmDados.adMaterial.Close;
    dmDados.adUnidades.Close;
    Free;
  end;
end;

procedure TfrmMain.Button3Click(Sender: TObject);
begin
  with TfmProdutos.Create(Self) do
  try
    dmDados.CnSql.Open;
    adMaterial.Open;
    adProdutos.Open;
    ShowModal;
  finally
    adMaterial.Close;
    adProdutos.Close;
    dmDados.CnSql.Close;
    Free;
  end;
end;

end.
