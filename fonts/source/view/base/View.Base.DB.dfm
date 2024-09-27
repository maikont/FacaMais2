inherited ViewBaseDB: TViewBaseDB
  Caption = 'Base DB Components'
  Font.Charset = DEFAULT_CHARSET
  OnDestroy = FormDestroy
  OnKeyDown = FormKeyDown
  TextHeight = 15
  object statusbarDB: TStatusBar [0]
    Left = 0
    Top = 362
    Width = 984
    Height = 19
    CustomHint = BalloonHint
    Panels = <
      item
        Width = 50
      end>
    ParentColor = True
  end
  object datasourceDB: TDataSource
    Left = 304
    Top = 96
  end
end
