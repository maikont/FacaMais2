inherited ViewBaseDB: TViewBaseDB
  Caption = 'Base DB Components'
  Font.Charset = DEFAULT_CHARSET
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  TextHeight = 15
  object panelbarCadastro: TPanel [0]
    Left = 0
    Top = 362
    Width = 984
    Height = 19
    CustomHint = BalloonHint
    Align = alBottom
    BevelOuter = bvNone
    TabOrder = 0
    ExplicitLeft = -2
    ExplicitTop = 324
    ExplicitWidth = 986
    object labelStbarCadastro: TLabel
      Left = 0
      Top = 0
      Width = 984
      Height = 19
      CustomHint = BalloonHint
      Align = alClient
      Alignment = taCenter
      Layout = tlCenter
      ExplicitWidth = 3
      ExplicitHeight = 15
    end
  end
  object datasourceDB: TDataSource
    Left = 304
    Top = 96
  end
end
