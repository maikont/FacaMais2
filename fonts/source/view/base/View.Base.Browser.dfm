inherited ViewBaseBrowser: TViewBaseBrowser
  Caption = 'Browser'
  ClientWidth = 734
  ExplicitWidth = 750
  TextHeight = 15
  object groupBrowser: TGroupBox [0]
    AlignWithMargins = True
    Left = 3
    Top = 3
    Width = 728
    Height = 89
    CustomHint = BalloonHint
    Align = alTop
    TabOrder = 0
    object labelPesquisaPor: TLabel
      Left = 10
      Top = 10
      Width = 74
      Height = 15
      CustomHint = BalloonHint
      Caption = 'Pesquisar por:'
    end
    object labelContendo: TLabel
      Left = 165
      Top = 10
      Width = 56
      Height = 15
      CustomHint = BalloonHint
      Caption = 'Contendo:'
    end
    object checkboxAtivos: TCheckBox
      Left = 375
      Top = 28
      Width = 97
      Height = 17
      CustomHint = BalloonHint
      Caption = 'Somente ativos'
      Checked = True
      State = cbChecked
      TabOrder = 0
    end
    object comboboxColunas: TComboBox
      Left = 10
      Top = 25
      Width = 145
      Height = 23
      CustomHint = BalloonHint
      Style = csDropDownList
      TabOrder = 1
    end
    object editConteudo: TEdit
      Left = 165
      Top = 25
      Width = 200
      Height = 23
      CustomHint = BalloonHint
      TabOrder = 2
    end
    object buttonPesquisar: TBitBtn
      Left = 290
      Top = 54
      Width = 75
      Height = 25
      CustomHint = BalloonHint
      Caption = '&Pesquisar'
      TabOrder = 3
    end
    object buttonConfirmar: TBitBtn
      Left = 472
      Top = 54
      Width = 75
      Height = 25
      CustomHint = BalloonHint
      Caption = '&Confirmar'
      TabOrder = 4
    end
    object buttonCancelar: TBitBtn
      Left = 397
      Top = 54
      Width = 75
      Height = 25
      CustomHint = BalloonHint
      Caption = 'C&ancelar'
      TabOrder = 5
    end
  end
  object panelLine01: TPanel [1]
    AlignWithMargins = True
    Left = 0
    Top = 98
    Width = 734
    Height = 1
    Margins.Left = 0
    Margins.Right = 0
    CustomHint = BalloonHint
    Align = alTop
    BevelOuter = bvNone
    Color = 12615680
    ParentBackground = False
    TabOrder = 1
    ExplicitLeft = -252
    ExplicitTop = 43
    ExplicitWidth = 986
  end
  object dbgridBrowser: TDBGrid [2]
    AlignWithMargins = True
    Left = 3
    Top = 105
    Width = 728
    Height = 254
    CustomHint = BalloonHint
    Align = alClient
    DataSource = datasourceBrowser
    TabOrder = 2
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = 4143160
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
  end
  object StatusBar1: TStatusBar [3]
    Left = 0
    Top = 362
    Width = 734
    Height = 19
    CustomHint = BalloonHint
    Panels = <>
    ExplicitLeft = 88
    ExplicitTop = 328
    ExplicitWidth = 0
  end
  object datasourceBrowser: TDataSource
    Left = 432
    Top = 144
  end
end
