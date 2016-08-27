object dmDados: TdmDados
  OldCreateOrder = False
  OnCreate = DataModuleCreate
  OnDestroy = DataModuleDestroy
  Left = 179
  Top = 316
  Height = 308
  Width = 299
  object CnAccess: TADOConnection
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=D:\Servicos\Para o ' +
      'CD RW\Prog\Delphi\ControleCusto\Gastos.mdb;Persist Security Info' +
      '=False;'
    LoginPrompt = False
    Mode = cmShareDenyNone
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 24
    Top = 24
  end
  object adUnidades: TADODataSet
    Connection = CnAccess
    CursorType = ctStatic
    CommandText = 'select * from Unidade'
    Parameters = <>
    Left = 136
    Top = 8
    object adUnidadesCodigo: TAutoIncField
      DisplayWidth = 12
      FieldName = 'Codigo'
      ReadOnly = True
    end
    object adUnidadesDescricao: TWideStringField
      DisplayWidth = 29
      FieldName = 'Descricao'
      Size = 255
    end
  end
  object adMaterial: TADODataSet
    Connection = CnAccess
    CursorType = ctStatic
    CommandText = 'select * from Material'
    Parameters = <>
    Left = 136
    Top = 56
    object adMaterialCodigo: TAutoIncField
      DisplayWidth = 18
      FieldName = 'Codigo'
      ReadOnly = True
    end
    object adMaterialDescricao: TWideStringField
      DisplayWidth = 54
      FieldName = 'Descricao'
      Size = 255
    end
    object adMaterialUnidadeDescricao: TStringField
      DisplayWidth = 19
      FieldKind = fkLookup
      FieldName = 'UnidadeDescricao'
      LookupDataSet = adUnidades
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Descricao'
      KeyFields = 'Unidade'
      Size = 50
      Lookup = True
    end
    object adMaterialValorUnitario: TBCDField
      DisplayWidth = 19
      FieldName = 'ValorUnitario'
      DisplayFormat = '#,###,###,##0.00'
      EditFormat = '#,###,###,##0.00'
      Precision = 19
    end
    object adMaterialUnidade: TIntegerField
      FieldName = 'Unidade'
      Visible = False
    end
  end
  object CnSql: TADOConnection
    ConnectionString = 
      'Provider=SQLOLEDB.1;Password=mb0306;Persist Security Info=True;U' +
      'ser ID=marleidebolsas;Initial Catalog=marleidebolsas;Data Source' +
      '=mssql.kinghost.net,1039'
    LoginPrompt = False
    Provider = 'SQLOLEDB.1'
    Left = 64
    Top = 128
  end
end
