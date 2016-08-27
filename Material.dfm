object fmMaterial: TfmMaterial
  Left = 473
  Top = 250
  Width = 624
  Height = 483
  Caption = 'MATERIAIS'
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  PixelsPerInch = 96
  TextHeight = 13
  object Panel2: TPanel
    Left = 0
    Top = 0
    Width = 608
    Height = 406
    Align = alClient
    TabOrder = 0
    object DBGrid1: TDBGrid
      Left = 1
      Top = 1
      Width = 606
      Height = 404
      Align = alClient
      DataSource = DataSource1
      TabOrder = 0
      TitleFont.Charset = DEFAULT_CHARSET
      TitleFont.Color = clWindowText
      TitleFont.Height = -11
      TitleFont.Name = 'MS Sans Serif'
      TitleFont.Style = []
      Columns = <
        item
          Expanded = False
          FieldName = 'Descricao'
          Width = 311
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'UnidadeDescricao'
          Width = 120
          Visible = True
        end
        item
          Expanded = False
          FieldName = 'ValorUnitario'
          Visible = True
        end>
    end
  end
  object Panel1: TPanel
    Left = 0
    Top = 406
    Width = 608
    Height = 41
    Align = alBottom
    TabOrder = 1
    object DBNavigator1: TDBNavigator
      Left = 16
      Top = 8
      Width = 232
      Height = 25
      DataSource = DataSource1
      VisibleButtons = [nbFirst, nbPrior, nbNext, nbLast, nbInsert, nbDelete, nbPost, nbCancel]
      TabOrder = 0
    end
  end
  object DataSource1: TDataSource
    DataSet = dmDados.adMaterial
    Left = 232
    Top = 72
  end
end
