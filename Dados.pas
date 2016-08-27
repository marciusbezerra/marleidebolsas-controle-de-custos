unit Dados;

interface

uses
  SysUtils, Classes, DB, ADODB;

type
  TdmDados = class(TDataModule)
    CnAccess: TADOConnection;
    adUnidades: TADODataSet;
    adMaterial: TADODataSet;
    adUnidadesCodigo: TAutoIncField;
    adUnidadesDescricao: TWideStringField;
    adMaterialCodigo: TAutoIncField;
    adMaterialDescricao: TWideStringField;
    adMaterialValorUnitario: TBCDField;
    adMaterialUnidade: TIntegerField;
    adMaterialUnidadeDescricao: TStringField;
    CnSql: TADOConnection;
    procedure DataModuleCreate(Sender: TObject);
    procedure DataModuleDestroy(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  dmDados: TdmDados;

implementation

uses Produtos, dialogs;

{$R *.dfm}



procedure TdmDados.DataModuleCreate(Sender: TObject);
var
  Path: String;
begin
  Path := ExtractFilePath(ParamStr(0));
  if (Path[Length(Path)] <> '\') then
    Path := Path + '\';
  Path := Path + 'Gastos.mdb';
  CnAccess.ConnectionString := 'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=' + Path + ';Persist Security Info=False';
end;

procedure TdmDados.DataModuleDestroy(Sender: TObject);
begin
  if (CnAccess.Connected) then CnAccess.Close;
end;

end.
