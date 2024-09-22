inherited ViewToolEditCaption: TViewToolEditCaption
  BorderStyle = bsNone
  Caption = 'Editar legenda:'
  ClientHeight = 72
  ClientWidth = 181
  OnKeyDown = FormKeyDown
  ExplicitWidth = 181
  ExplicitHeight = 72
  TextHeight = 15
  object grouEditCaption: TGroupBox [0]
    AlignWithMargins = True
    Left = 3
    Top = 3
    Width = 175
    Height = 66
    CustomHint = BalloonHint
    Align = alClient
    TabOrder = 0
    ExplicitWidth = 184
    ExplicitHeight = 78
    object labelCaption: TLabel
      Left = 10
      Top = 10
      Width = 45
      Height = 15
      CustomHint = BalloonHint
      Caption = 'Legenda'
    end
    object editCaption: TEdit
      Left = 10
      Top = 25
      Width = 150
      Height = 23
      CustomHint = BalloonHint
      TabOrder = 0
    end
  end
  inherited ImageHint: TImageList
    Left = 42
    Top = 12
  end
  inherited BalloonHint: TBalloonHint
    Left = 43
    Top = 69
  end
end
