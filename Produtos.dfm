object fmProdutos: TfmProdutos
  Left = 283
  Top = 186
  Width = 805
  Height = 500
  Caption = 'CUSTO DOS PRODUTOS'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  WindowState = wsMaximized
  PixelsPerInch = 96
  TextHeight = 13
  object Panel1: TPanel
    Left = 0
    Top = 0
    Width = 156
    Height = 423
    Align = alLeft
    TabOrder = 0
    object lsProdutos: TDBLookupListBox
      Left = 1
      Top = 1
      Width = 154
      Height = 404
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -16
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      KeyField = 'ID'
      ListField = 'Titulo'
      ListSource = dsProdutos
      ParentFont = False
      TabOrder = 0
      OnClick = lsProdutosClick
    end
  end
  object Panel2: TPanel
    Left = 156
    Top = 0
    Width = 633
    Height = 423
    Align = alClient
    TabOrder = 1
    object DBGrid2: TDBGrid
      Left = 1
      Top = 1
      Width = 631
      Height = 392
      Align = alClient
      DataSource = dsProdMaterial
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'MS Sans Serif'
      Font.Style = []
      ParentFont = False
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      OnExit = DBGrid2Exit
      Columns = <
        item
          Expanded = False
          FieldName = 'Codigo'
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Material'
          Width = 276
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ValorUnitario'
          Width = 87
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'Quantidade'
          Width = 65
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ValorTotal'
          Width = 106
          Visible = True
        end>
    end
    object Panel4: TPanel
      Left = 1
      Top = 393
      Width = 631
      Height = 29
      Align = alBottom
      BevelOuter = bvLowered
      TabOrder = 1
      DesignSize = (
        631
        29)
      object DBText1: TDBText
        Left = 501
        Top = 8
        Width = 121
        Height = 17
        Alignment = taRightJustify
        Anchors = [akTop, akRight]
        DataField = 'TotalGeral'
        DataSource = DataSource3
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object Label1: TLabel
        Left = 277
        Top = 8
        Width = 212
        Height = 20
        Alignment = taRightJustify
        Anchors = [akTop, akRight]
        AutoSize = False
        Caption = 'CUSTO DO PRODUTO:'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
      end
      object lbAguarde: TLabel
        Left = 8
        Top = 8
        Width = 289
        Height = 20
        AutoSize = False
        Caption = 'AGUARDE, ATUALIZANDO....'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -16
        Font.Name = 'MS Sans Serif'
        Font.Style = [fsBold]
        ParentFont = False
        Visible = False
      end
    end
  end
  object Panel3: TPanel
    Left = 0
    Top = 423
    Width = 789
    Height = 41
    Align = alBottom
    TabOrder = 2
    object Nav: TDBNavigator
      Left = 16
      Top = 8
      Width = 232
      Height = 25
      DataSource = dsProdMaterial
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel]
      TabOrder = 0
    end
    object Button1: TButton
      Left = 256
      Top = 8
      Width = 169
      Height = 25
      Caption = 'Gerar script de atualiza'#231#227'o'
      TabOrder = 1
      OnClick = Button1Click
    end
    object btAtualizar: TButton
      Left = 432
      Top = 8
      Width = 169
      Height = 25
      Caption = 'Atualizar Produtos'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -11
      Font.Name = 'MS Sans Serif'
      Font.Style = [fsBold]
      ParentFont = False
      TabOrder = 2
      OnClick = btAtualizarClick
    end
  end
  object dsProdutos: TDataSource
    DataSet = adProdutos
    Left = 176
    Top = 48
  end
  object dsProdMaterial: TDataSource
    DataSet = adProdutoMaterial
    Left = 200
    Top = 193
  end
  object adProdutoMaterial: TADODataSet
    Connection = dmDados.CnAccess
    CursorType = ctStatic
    BeforePost = adProdutoMaterialBeforePost
    AfterPost = adProdutoMaterialAfterPost
    CommandText = 'select * from ProdutoMaterial where CodProduto = :Codigo'
    Parameters = <
      item
        Name = 'Codigo'
        Attributes = [paNullable]
        DataType = ftInteger
        NumericScale = 255
        Precision = 255
        Value = 90
      end>
    Left = 56
    Top = 88
    object adProdutoMaterialCodigo: TAutoIncField
      FieldName = 'Codigo'
      ReadOnly = True
    end
    object adProdutoMaterialCodProduto: TIntegerField
      FieldName = 'CodProduto'
      Visible = False
    end
    object adProdutoMaterialCodMaterial: TIntegerField
      FieldName = 'CodMaterial'
      Visible = False
      OnChange = adProdutoMaterialCodMaterialChange
    end
    object adProdutoMaterialMaterial: TStringField
      FieldKind = fkLookup
      FieldName = 'Material'
      LookupDataSet = adMaterial
      LookupKeyFields = 'Codigo'
      LookupResultField = 'Descricao'
      KeyFields = 'CodMaterial'
      Size = 50
      Lookup = True
    end
    object adProdutoMaterialValorUnitario: TBCDField
      FieldName = 'ValorUnitario'
      OnChange = adProdutoMaterialValorUnitarioChange
      DisplayFormat = '#,###,###,##0.00'
      EditFormat = '#,###,###,##0.00'
      Precision = 19
    end
    object adProdutoMaterialQuantidade: TFloatField
      FieldName = 'Quantidade'
      OnChange = adProdutoMaterialQuantidadeChange
      DisplayFormat = '#,###,###,##0.00'
      EditFormat = '#,###,###,##0.00'
    end
    object adProdutoMaterialValorTotal: TBCDField
      FieldName = 'ValorTotal'
      DisplayFormat = '#,###,###,##0.00'
      EditFormat = '#,###,###,##0.00'
      Precision = 19
    end
  end
  object adProdutos: TADODataSet
    Connection = dmDados.CnSql
    CursorType = ctStatic
    CommandText = 
      'select ID, cast(ID as varchar(4)) +'#39' - '#39'+Titulo As Titulo from P' +
      'rodutos ORDER BY ID'
    Parameters = <>
    Left = 112
    Top = 192
    object adProdutosID: TAutoIncField
      FieldName = 'ID'
      ReadOnly = True
    end
    object adProdutosTitulo: TWideStringField
      FieldName = 'Titulo'
      Size = 50
    end
  end
  object adMaterial: TADODataSet
    Connection = dmDados.CnAccess
    CursorType = ctStatic
    CommandText = 'select * from Material order by descricao'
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
      LookupDataSet = dmDados.adUnidades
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
  object DataSource3: TDataSource
    DataSet = TotalProduto
    Left = 592
    Top = 305
  end
  object TotalProduto: TADODataSet
    Connection = dmDados.CnAccess
    CommandText = 
      'select sum(ValorTotal) as TotalGeral from ProdutoMaterial where ' +
      'CodProduto = :CodProduto'
    Parameters = <
      item
        Name = 'CodProduto'
        Attributes = [paNullable]
        DataType = ftWideString
        NumericScale = 255
        Precision = 255
        Size = 510
        Value = Null
      end>
    Left = 512
    Top = 312
    object TotalProdutoTotalGeral: TBCDField
      FieldName = 'TotalGeral'
      DisplayFormat = '#,###,###,##0.00'
      EditFormat = '#,###,###,##0.00'
      Precision = 19
    end
  end
  object qyAtualizacaoSoma: TADOQuery
    Connection = dmDados.CnAccess
    Parameters = <>
    Left = 273
    Top = 112
  end
  object qySqlServer: TADOQuery
    Connection = dmDados.CnSql
    Parameters = <>
    Left = 329
    Top = 200
  end
end
