inherited ViewBaseBrowser: TViewBaseBrowser
  BorderIcons = [biSystemMenu, biMaximize]
  Caption = 'Browser'
  ClientHeight = 561
  OnKeyDown = FormKeyDown
  ExplicitHeight = 600
  TextHeight = 15
  object groupBrowser: TGroupBox [0]
    AlignWithMargins = True
    Left = 3
    Top = 3
    Width = 978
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
      Left = 450
      Top = 28
      Width = 97
      Height = 17
      CustomHint = BalloonHint
      Caption = 'Somente ativos'
      Checked = True
      State = cbChecked
      TabOrder = 2
    end
    object comboboxColunas: TComboBox
      Left = 10
      Top = 25
      Width = 145
      Height = 23
      CustomHint = BalloonHint
      Style = csDropDownList
      ItemIndex = 0
      TabOrder = 0
      Text = 'Qualquer parte'
      Items.Strings = (
        'Qualquer parte')
    end
    object editConteudo: TEdit
      Left = 165
      Top = 25
      Width = 250
      Height = 23
      CustomHint = BalloonHint
      TabOrder = 1
      OnKeyDown = editConteudoKeyDown
    end
    object buttonPesquisar: TBitBtn
      Left = 340
      Top = 54
      Width = 75
      Height = 25
      CustomHint = BalloonHint
      Caption = '&Pesquisar'
      TabOrder = 3
      OnClick = buttonPesquisarClick
    end
    object buttonConfirmar: TBitBtn
      Left = 450
      Top = 54
      Width = 75
      Height = 25
      CustomHint = BalloonHint
      Caption = '&Confirmar'
      TabOrder = 4
      OnClick = buttonConfirmarClick
    end
    object buttonCancelar: TBitBtn
      Left = 525
      Top = 54
      Width = 75
      Height = 25
      CustomHint = BalloonHint
      Caption = 'C&ancelar'
      TabOrder = 5
      OnClick = buttonCancelarClick
    end
  end
  object panelLine01: TPanel [1]
    AlignWithMargins = True
    Left = 0
    Top = 98
    Width = 984
    Height = 1
    Margins.Left = 0
    Margins.Right = 0
    CustomHint = BalloonHint
    Align = alTop
    BevelOuter = bvNone
    Color = 12615680
    ParentBackground = False
    TabOrder = 1
  end
  object dbgridBrowser: TDBGrid [2]
    AlignWithMargins = True
    Left = 3
    Top = 105
    Width = 978
    Height = 428
    CustomHint = BalloonHint
    Align = alClient
    DataSource = datasourceBrowser
    Options = [dgTitles, dgIndicator, dgColumnResize, dgColLines, dgRowLines, dgTabs, dgRowSelect, dgConfirmDelete, dgCancelOnExit, dgTitleClick, dgTitleHotTrack]
    TabOrder = 2
    TitleFont.Charset = ANSI_CHARSET
    TitleFont.Color = 4143160
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    OnDblClick = dbgridBrowserDblClick
    OnKeyDown = dbgridBrowserKeyDown
    OnTitleClick = dbgridBrowserTitleClick
  end
  object panelStatus: TPanel [3]
    Left = 0
    Top = 536
    Width = 984
    Height = 25
    CustomHint = BalloonHint
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 3
    object labelRecordCount: TLabel
      AlignWithMargins = True
      Left = 121
      Top = 3
      Width = 860
      Height = 19
      CustomHint = BalloonHint
      Align = alClient
      Caption = '0'
      Layout = tlCenter
      ExplicitWidth = 6
      ExplicitHeight = 15
    end
    object labelRecordCountTitle: TLabel
      AlignWithMargins = True
      Left = 3
      Top = 3
      Width = 112
      Height = 19
      CustomHint = BalloonHint
      Align = alLeft
      Caption = 'Registros carregados:'
      Layout = tlCenter
      ExplicitHeight = 15
    end
  end
  object datasourceBrowser: TDataSource
    Left = 432
    Top = 144
  end
end
