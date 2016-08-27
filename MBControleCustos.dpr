program MBControleCustos;

uses
  Forms,
  Main in 'Main.pas' {frmMain},
  Unidades in 'Unidades.pas' {fmUnidade},
  Dados in 'Dados.pas' {dmDados: TDataModule},
  Material in 'Material.pas' {fmMaterial},
  Produtos in 'Produtos.pas' {fmProdutos},
  Script in 'Script.pas' {fmScript};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TdmDados, dmDados);
  Application.CreateForm(TfrmMain, frmMain);
  Application.Run;
end.
