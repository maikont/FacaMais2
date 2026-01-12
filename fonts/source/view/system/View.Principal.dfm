inherited ViewMain: TViewMain
  BorderIcons = [biSystemMenu, biMinimize, biMaximize]
  Caption = 'Fa'#231'a+ Sistema de Gest'#227'o'
  ClientHeight = 461
  Color = clWhite
  Position = poScreenCenter
  WindowState = wsMaximized
  OnCloseQuery = FormCloseQuery
  ExplicitHeight = 500
  TextHeight = 15
  object cardpanelPrincipal: TCardPanel [0]
    Left = 0
    Top = 70
    Width = 984
    Height = 391
    CustomHint = BalloonHint
    Align = alClient
    ActiveCard = cardSistema
    BevelOuter = bvNone
    TabOrder = 2
    ExplicitWidth = 734
    object cardSistema: TCard
      Left = 0
      Top = 0
      Width = 984
      Height = 391
      CustomHint = BalloonHint
      Caption = 'Sistema'
      CardIndex = 0
      TabOrder = 0
      ExplicitWidth = 734
    end
  end
  object panelToolbar: TPanel [1]
    Left = 0
    Top = 0
    Width = 984
    Height = 40
    CustomHint = BalloonHint
    Align = alTop
    BevelOuter = bvNone
    Color = 12615680
    Padding.Left = 3
    Padding.Top = 3
    Padding.Right = 3
    Padding.Bottom = 3
    ParentBackground = False
    TabOrder = 0
    ExplicitWidth = 734
    object imageMenu: TImage
      AlignWithMargins = True
      Left = 6
      Top = 3
      Width = 40
      Height = 34
      Margins.Top = 0
      Margins.Bottom = 0
      CustomHint = BalloonHint
      Align = alLeft
      Center = True
      Picture.Data = {
        0954506E67496D61676589504E470D0A1A0A0000000D49484452000000200000
        00200806000000737A7AF4000000097048597300000EC300000EC301C76FA864
        0000001974455874536F667477617265007777772E696E6B73636170652E6F72
        679BEE3C1A000001CF4944415478DAED9739480341144067152D3C0A0BC1C65E
        2CC442AD44101B0FAC8C079662E185363612A209889D202262A788E2818278B4
        DA28A2041B0B2B512C2C62A312100F88EFB31309CBE630D944840C3C66B3FB67
        FE9BD9995962A83F2E4656E05F0B8442A12AAA5ECBED75C330AE3325E0A59AB2
        DCF622E0CB0A382A10ED5D4347A6046C47AADB67059C13D0EFBAC5127304AE54
        05E8BB88AA019AA09C982E3B01693869692B09729211A0BF1AAA769DB40EF274
        8C9F98DA4C08DC5055D8CCFC34319EB40AD057BE32B7AACB46A09E98B374090C
        C11A6C43B34DF2672845E0CB698137188553D8854A655F7648DE19FEE194C039
        F42973A12D42A12536001E1DEB4660C52981776906D2E182B27FDF07D04FD200
        FD17731DE43AE484C0302C410FCC4299E5F9238C936C43C528C9089CE8D1CB62
        9A83464BFC879E0D1FC95F559C92A880C4C9A132A3134F28F3EB981B11F7099B
        3AF16DBCC4890A3CC1201C42358C41B79E91707981659827F15DA2896309C86A
        DE873DF0839CD9035AE027142E61552071F0B789A3099450C947A315DA947986
        17E8C772705CE8D9D84A66B4310548EE56E6360A8F54A6F64A2387CB71228B2A
        1581112A994A19D93D3C44EED77495FFFDC7242BE044F9065425D6214CE5C7B7
        0000000049454E44AE426082}
      Proportional = True
      ExplicitLeft = 13
      ExplicitTop = 8
    end
    object buttonSetting: TSpeedButton
      AlignWithMargins = True
      Left = 954
      Top = 8
      Width = 24
      Height = 24
      Hint = 'Configura'#231#245'es do sistema||0'
      Margins.Top = 5
      Margins.Bottom = 5
      CustomHint = BalloonHint
      Align = alRight
      Glyph.Data = {
        36030000424D3603000000000000360000002800000010000000100000000100
        18000000000000030000C30E0000C30E00000000000000000000FFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFF2F2F0BDB8ADBDB8ADF2F2F0FFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9E978764
        5B45645B459E9787FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
        F6F5F479705D8C8572F8F8F77E7663645B45645B457E7663F8F8F78C85727971
        5CF9F8F8FFFFFFFFFFFFFFFFFFFFFFFF79705B645B45645B45645B45645B4564
        5B45645B45645B45655C456F654C776C51A59D8BFFFFFFFFFFFFFFFFFFFFFFFF
        8C8572645B45645B45726A55B4AEA1D5D1C8D5D1C8B5AFA28278607A6F547A6F
        54B9B3A5FFFFFFFFFFFFFFFFFFFFFFFFF8F8F7655C45807764D3CFC5D9D5CBCA
        C3B6CAC3B6D9D5CBD5D0C6857B627E7359FCFCFBFFFFFFFFFFFFF2F2F09D9787
        7F7662645B45BBB6A8D9D4CBB4AB99AEA490AEA490B4AB98D9D5CBBBB4A57A6F
        54ACA594C7C2B7F9F9F8C1BBB2645B45645B45645B45CEC9BCCAC4B6AEA490AE
        A490AEA490AEA490CAC3B6D6D2C87A6F547A6F547A6F54DEDBD5C1BBB2645B45
        645B45645B45CCC7BAC9C3B6AEA490AEA490AEA490AEA490CAC4B6D7D2C97A6F
        547A6F547A6F54DEDBD5F2F2F09D97877F7662645B45BFB9ABD6D2C7B3AB98AE
        A490AEA490B4AB99D9D5CBBCB5A67A6F54ACA594C7C2B7F9F9F8FFFFFFFFFFFF
        F8F8F7645B457B745FC9C3B5D6D2C7CAC4B6CAC4B6D9D5CBD4D0C6857B627E73
        59FCFCFBFFFFFFFFFFFFFFFFFFFFFFFF8C8572645B45645B457F7863C2BBADCD
        C7BACEC8BDC0BAAB9086707A6F547A6F54B9B3A5FFFFFFFFFFFFFFFFFFFFFFFF
        79705B645B45645B457268507A6F547A6F547A6F547A6F547E73597A6F547A6F
        54A59D8BFFFFFFFFFFFFFFFFFFFFFFFFF6F5F479705B8C8572FBFBFAABA4927A
        6F547A6F54ABA493FCFCFBB9B3A5A59D8BFBFAFAFFFFFFFFFFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFC7C2B77A6F547A6F54C7C3B7FFFFFFFFFFFFFFFF
        FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9F8F7DC
        D9D2DCD9D2F9F9F8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
      Layout = blGlyphRight
      ParentShowHint = False
      ShowHint = True
      OnClick = buttonSettingClick
      ExplicitLeft = 894
    end
    object panelSistema: TPanel
      Left = 49
      Top = 3
      Width = 400
      Height = 34
      CustomHint = BalloonHint
      Align = alLeft
      BevelOuter = bvNone
      TabOrder = 0
      object labelTitle: TLabel
        AlignWithMargins = True
        Left = 3
        Top = 0
        Width = 394
        Height = 21
        Margins.Top = 0
        Margins.Bottom = 0
        CustomHint = BalloonHint
        Align = alTop
        Caption = 'Fa'#231'a+ Sistema de Gest'#227'o'
        Color = 2173212
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -16
        Font.Name = 'Segoe UI Semibold'
        Font.Style = [fsBold]
        ParentColor = False
        ParentFont = False
        Layout = tlCenter
        ExplicitWidth = 181
      end
      object labelVersao: TLabel
        AlignWithMargins = True
        Left = 5
        Top = 21
        Width = 8
        Height = 13
        Margins.Left = 5
        Margins.Top = 0
        Margins.Right = 6
        Margins.Bottom = 0
        CustomHint = BalloonHint
        Align = alLeft
        Caption = 'v.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWhite
        Font.Height = -11
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object labelConexao: TLabel
        AlignWithMargins = True
        Left = 22
        Top = 21
        Width = 51
        Height = 13
        Margins.Top = 0
        Margins.Right = 5
        Margins.Bottom = 0
        CustomHint = BalloonHint
        Align = alLeft
        Caption = 'Conex'#227'o: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 9934847
        Font.Height = -11
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object labelUsuario: TLabel
        AlignWithMargins = True
        Left = 81
        Top = 21
        Width = 45
        Height = 13
        Margins.Top = 0
        Margins.Right = 5
        Margins.Bottom = 0
        CustomHint = BalloonHint
        Align = alLeft
        Caption = 'Usu'#225'rio: '
        Font.Charset = DEFAULT_CHARSET
        Font.Color = 9934847
        Font.Height = -11
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        ExplicitLeft = 347
      end
    end
  end
  object panelToolBarTab: TPanel [2]
    Left = 0
    Top = 40
    Width = 984
    Height = 30
    CustomHint = BalloonHint
    Align = alTop
    BevelOuter = bvNone
    Color = 9129216
    Font.Charset = ANSI_CHARSET
    Font.Color = 8163695
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 1
    ExplicitWidth = 734
    object tabPrincipal: TChromeTabs
      Left = 0
      Top = 0
      Width = 984
      Height = 30
      CustomHint = BalloonHint
      OnActiveTabChanged = tabPrincipalActiveTabChanged
      OnButtonCloseTabClick = tabPrincipalButtonCloseTabClick
      ActiveTabIndex = -1
      Options.Display.CloseButton.Offsets.Vertical = 6
      Options.Display.CloseButton.Offsets.Horizontal = 2
      Options.Display.CloseButton.Height = 14
      Options.Display.CloseButton.Width = 14
      Options.Display.CloseButton.AutoHide = True
      Options.Display.CloseButton.Visibility = bvAll
      Options.Display.CloseButton.AutoHideWidth = 20
      Options.Display.CloseButton.CrossRadialOffset = 4
      Options.Display.AddButton.Offsets.Vertical = 10
      Options.Display.AddButton.Offsets.Horizontal = 2
      Options.Display.AddButton.Height = 14
      Options.Display.AddButton.Width = 31
      Options.Display.AddButton.ShowPlusSign = False
      Options.Display.AddButton.Visibility = avNone
      Options.Display.AddButton.HorizontalOffsetFloating = -3
      Options.Display.ScrollButtonLeft.Offsets.Vertical = 10
      Options.Display.ScrollButtonLeft.Offsets.Horizontal = 1
      Options.Display.ScrollButtonLeft.Height = 15
      Options.Display.ScrollButtonLeft.Width = 15
      Options.Display.ScrollButtonRight.Offsets.Vertical = 10
      Options.Display.ScrollButtonRight.Offsets.Horizontal = 1
      Options.Display.ScrollButtonRight.Height = 15
      Options.Display.ScrollButtonRight.Width = 15
      Options.Display.TabModifiedGlow.Style = msRightToLeft
      Options.Display.TabModifiedGlow.VerticalOffset = -6
      Options.Display.TabModifiedGlow.Height = 30
      Options.Display.TabModifiedGlow.Width = 100
      Options.Display.TabModifiedGlow.AnimationPeriodMS = 4000
      Options.Display.TabModifiedGlow.EaseType = ttEaseInOutQuad
      Options.Display.TabModifiedGlow.AnimationUpdateMS = 50
      Options.Display.Tabs.SeeThroughTabs = False
      Options.Display.Tabs.TabOverlap = 15
      Options.Display.Tabs.ContentOffsetLeft = 18
      Options.Display.Tabs.ContentOffsetRight = 16
      Options.Display.Tabs.OffsetLeft = 0
      Options.Display.Tabs.OffsetTop = 4
      Options.Display.Tabs.OffsetRight = 0
      Options.Display.Tabs.OffsetBottom = 0
      Options.Display.Tabs.MinWidth = 100
      Options.Display.Tabs.MaxWidth = 200
      Options.Display.Tabs.TabWidthFromContent = True
      Options.Display.Tabs.PinnedWidth = 40
      Options.Display.Tabs.ImageOffsetLeft = 13
      Options.Display.Tabs.TextTrimType = tttFade
      Options.Display.Tabs.Orientation = toTop
      Options.Display.Tabs.BaseLineTabRegionOnly = True
      Options.Display.Tabs.WordWrap = False
      Options.Display.Tabs.TextAlignmentHorizontal = taLeftJustify
      Options.Display.Tabs.TextAlignmentVertical = taVerticalCenter
      Options.Display.Tabs.ShowImages = True
      Options.Display.Tabs.ShowPinnedTabText = True
      Options.Display.TabContainer.TransparentBackground = True
      Options.Display.TabContainer.OverlayButtons = True
      Options.Display.TabContainer.PaddingLeft = 0
      Options.Display.TabContainer.PaddingRight = 0
      Options.Display.TabMouseGlow.Offsets.Vertical = 0
      Options.Display.TabMouseGlow.Offsets.Horizontal = 0
      Options.Display.TabMouseGlow.Height = 200
      Options.Display.TabMouseGlow.Width = 200
      Options.Display.TabMouseGlow.Visible = True
      Options.Display.TabSpinners.Upload.ReverseDirection = True
      Options.Display.TabSpinners.Upload.RenderedAnimationStep = 2
      Options.Display.TabSpinners.Upload.Position.Offsets.Vertical = 0
      Options.Display.TabSpinners.Upload.Position.Offsets.Horizontal = 0
      Options.Display.TabSpinners.Upload.Position.Height = 16
      Options.Display.TabSpinners.Upload.Position.Width = 16
      Options.Display.TabSpinners.Upload.SweepAngle = 135
      Options.Display.TabSpinners.Download.ReverseDirection = False
      Options.Display.TabSpinners.Download.RenderedAnimationStep = 5
      Options.Display.TabSpinners.Download.Position.Offsets.Vertical = 0
      Options.Display.TabSpinners.Download.Position.Offsets.Horizontal = 0
      Options.Display.TabSpinners.Download.Position.Height = 16
      Options.Display.TabSpinners.Download.Position.Width = 16
      Options.Display.TabSpinners.Download.SweepAngle = 135
      Options.Display.TabSpinners.AnimationUpdateMS = 50
      Options.Display.TabSpinners.HideImagesWhenSpinnerVisible = True
      Options.DragDrop.DragType = dtBetweenContainers
      Options.DragDrop.DragOutsideImageAlpha = 220
      Options.DragDrop.DragOutsideDistancePixels = 30
      Options.DragDrop.DragStartPixels = 20
      Options.DragDrop.DragControlImageResizeFactor = 0.500000000000000000
      Options.DragDrop.DragCursor = crDefault
      Options.DragDrop.DragDisplay = ddTabAndControl
      Options.DragDrop.DragFormBorderWidth = 2
      Options.DragDrop.DragFormBorderColor = 8421504
      Options.DragDrop.ContrainDraggedTabWithinContainer = True
      Options.Animation.DefaultMovementAnimationTimeMS = 100
      Options.Animation.DefaultStyleAnimationTimeMS = 300
      Options.Animation.AnimationTimerInterval = 0
      Options.Animation.MinimumTabAnimationWidth = 40
      Options.Animation.DefaultMovementEaseType = ttLinearTween
      Options.Animation.DefaultStyleEaseType = ttLinearTween
      Options.Animation.MovementAnimations.TabAdd.UseDefaultEaseType = True
      Options.Animation.MovementAnimations.TabAdd.UseDefaultAnimationTime = True
      Options.Animation.MovementAnimations.TabAdd.EaseType = ttEaseOutExpo
      Options.Animation.MovementAnimations.TabAdd.AnimationTimeMS = 500
      Options.Animation.MovementAnimations.TabDelete.UseDefaultEaseType = True
      Options.Animation.MovementAnimations.TabDelete.UseDefaultAnimationTime = True
      Options.Animation.MovementAnimations.TabDelete.EaseType = ttEaseOutExpo
      Options.Animation.MovementAnimations.TabDelete.AnimationTimeMS = 500
      Options.Animation.MovementAnimations.TabMove.UseDefaultEaseType = False
      Options.Animation.MovementAnimations.TabMove.UseDefaultAnimationTime = False
      Options.Animation.MovementAnimations.TabMove.EaseType = ttEaseOutExpo
      Options.Animation.MovementAnimations.TabMove.AnimationTimeMS = 500
      Options.Behaviour.BackgroundDblClickMaximiseRestoreForm = True
      Options.Behaviour.BackgroundDragMovesForm = True
      Options.Behaviour.TabSmartDeleteResizing = True
      Options.Behaviour.TabSmartDeleteResizeCancelDelay = 700
      Options.Behaviour.UseBuiltInPopupMenu = True
      Options.Behaviour.TabRightClickSelect = True
      Options.Behaviour.ActivateNewTab = True
      Options.Behaviour.DebugMode = False
      Options.Behaviour.CloseOnWheel = True
      Options.Behaviour.IgnoreDoubleClicksWhileAnimatingMovement = True
      Options.Scrolling.Enabled = True
      Options.Scrolling.ScrollButtons = csbNone
      Options.Scrolling.ScrollStep = 20
      Options.Scrolling.ScrollRepeatDelay = 20
      Options.Scrolling.AutoHideButtons = False
      Options.Scrolling.DragScroll = True
      Options.Scrolling.DragScrollOffset = 50
      Options.Scrolling.MouseWheelScroll = True
      Tabs = <>
      LookAndFeel.TabsContainer.StartColor = clNone
      LookAndFeel.TabsContainer.StopColor = clNone
      LookAndFeel.TabsContainer.StartAlpha = 255
      LookAndFeel.TabsContainer.StopAlpha = 255
      LookAndFeel.TabsContainer.OutlineColor = 9129216
      LookAndFeel.TabsContainer.OutlineSize = 2.000000000000000000
      LookAndFeel.TabsContainer.OutlineAlpha = 0
      LookAndFeel.Tabs.BaseLine.Color = 9129216
      LookAndFeel.Tabs.BaseLine.Thickness = 1.000000000000000000
      LookAndFeel.Tabs.BaseLine.Alpha = 255
      LookAndFeel.Tabs.Modified.CentreColor = clNone
      LookAndFeel.Tabs.Modified.OutsideColor = clNone
      LookAndFeel.Tabs.Modified.CentreAlpha = 130
      LookAndFeel.Tabs.Modified.OutsideAlpha = 0
      LookAndFeel.Tabs.DefaultFont.Name = 'Segoe UI Semibold'
      LookAndFeel.Tabs.DefaultFont.Color = clWhite
      LookAndFeel.Tabs.DefaultFont.Size = 10
      LookAndFeel.Tabs.DefaultFont.Alpha = 255
      LookAndFeel.Tabs.DefaultFont.TextRenderingMode = TextRenderingHintClearTypeGridFit
      LookAndFeel.Tabs.MouseGlow.CentreColor = clNone
      LookAndFeel.Tabs.MouseGlow.OutsideColor = clNone
      LookAndFeel.Tabs.MouseGlow.CentreAlpha = 0
      LookAndFeel.Tabs.MouseGlow.OutsideAlpha = 0
      LookAndFeel.Tabs.Spinners.Upload.Color = clNone
      LookAndFeel.Tabs.Spinners.Upload.Thickness = 2.500000000000000000
      LookAndFeel.Tabs.Spinners.Upload.Alpha = 255
      LookAndFeel.Tabs.Spinners.Download.Color = clNone
      LookAndFeel.Tabs.Spinners.Download.Thickness = 2.500000000000000000
      LookAndFeel.Tabs.Spinners.Download.Alpha = 255
      LookAndFeel.Tabs.Active.Font.Name = 'Segoe UI Semibold'
      LookAndFeel.Tabs.Active.Font.Color = 4143160
      LookAndFeel.Tabs.Active.Font.Size = 9
      LookAndFeel.Tabs.Active.Font.Alpha = 100
      LookAndFeel.Tabs.Active.Font.TextRenderingMode = TextRenderingHintClearTypeGridFit
      LookAndFeel.Tabs.Active.Font.UseDefaultFont = True
      LookAndFeel.Tabs.Active.Style.StartColor = 16750899
      LookAndFeel.Tabs.Active.Style.StopColor = 16750899
      LookAndFeel.Tabs.Active.Style.StartAlpha = 255
      LookAndFeel.Tabs.Active.Style.StopAlpha = 255
      LookAndFeel.Tabs.Active.Style.OutlineColor = 16750899
      LookAndFeel.Tabs.Active.Style.OutlineSize = 1.000000000000000000
      LookAndFeel.Tabs.Active.Style.OutlineAlpha = 255
      LookAndFeel.Tabs.NotActive.Font.Name = 'Segoe UI Semibold'
      LookAndFeel.Tabs.NotActive.Font.Color = clCream
      LookAndFeel.Tabs.NotActive.Font.Size = 9
      LookAndFeel.Tabs.NotActive.Font.Alpha = 215
      LookAndFeel.Tabs.NotActive.Font.TextRenderingMode = TextRenderingHintClearTypeGridFit
      LookAndFeel.Tabs.NotActive.Font.UseDefaultFont = False
      LookAndFeel.Tabs.NotActive.Style.StartColor = 12615680
      LookAndFeel.Tabs.NotActive.Style.StopColor = 12615680
      LookAndFeel.Tabs.NotActive.Style.StartAlpha = 210
      LookAndFeel.Tabs.NotActive.Style.StopAlpha = 210
      LookAndFeel.Tabs.NotActive.Style.OutlineColor = 12615680
      LookAndFeel.Tabs.NotActive.Style.OutlineSize = 1.000000000000000000
      LookAndFeel.Tabs.NotActive.Style.OutlineAlpha = 215
      LookAndFeel.Tabs.Hot.Font.Name = 'Segoe UI Semibold'
      LookAndFeel.Tabs.Hot.Font.Color = clWhite
      LookAndFeel.Tabs.Hot.Font.Size = 10
      LookAndFeel.Tabs.Hot.Font.Alpha = 215
      LookAndFeel.Tabs.Hot.Font.TextRenderingMode = TextRenderingHintClearTypeGridFit
      LookAndFeel.Tabs.Hot.Font.UseDefaultFont = False
      LookAndFeel.Tabs.Hot.Style.StartColor = 13395456
      LookAndFeel.Tabs.Hot.Style.StopColor = 13395456
      LookAndFeel.Tabs.Hot.Style.StartAlpha = 255
      LookAndFeel.Tabs.Hot.Style.StopAlpha = 255
      LookAndFeel.Tabs.Hot.Style.OutlineColor = 13395456
      LookAndFeel.Tabs.Hot.Style.OutlineSize = 1.000000000000000000
      LookAndFeel.Tabs.Hot.Style.OutlineAlpha = 235
      LookAndFeel.CloseButton.Cross.Normal.Color = clWhite
      LookAndFeel.CloseButton.Cross.Normal.Thickness = 1.500000000000000000
      LookAndFeel.CloseButton.Cross.Normal.Alpha = 255
      LookAndFeel.CloseButton.Cross.Down.Color = clWhite
      LookAndFeel.CloseButton.Cross.Down.Thickness = 2.000000000000000000
      LookAndFeel.CloseButton.Cross.Down.Alpha = 220
      LookAndFeel.CloseButton.Cross.Hot.Color = clWhite
      LookAndFeel.CloseButton.Cross.Hot.Thickness = 2.000000000000000000
      LookAndFeel.CloseButton.Cross.Hot.Alpha = 220
      LookAndFeel.CloseButton.Circle.Normal.StartColor = 3487169
      LookAndFeel.CloseButton.Circle.Normal.StopColor = 3487169
      LookAndFeel.CloseButton.Circle.Normal.StartAlpha = 0
      LookAndFeel.CloseButton.Circle.Normal.StopAlpha = 0
      LookAndFeel.CloseButton.Circle.Normal.OutlineColor = 3487169
      LookAndFeel.CloseButton.Circle.Normal.OutlineSize = 1.000000000000000000
      LookAndFeel.CloseButton.Circle.Normal.OutlineAlpha = 0
      LookAndFeel.CloseButton.Circle.Down.StartColor = clRed
      LookAndFeel.CloseButton.Circle.Down.StopColor = clRed
      LookAndFeel.CloseButton.Circle.Down.StartAlpha = 255
      LookAndFeel.CloseButton.Circle.Down.StopAlpha = 255
      LookAndFeel.CloseButton.Circle.Down.OutlineColor = clRed
      LookAndFeel.CloseButton.Circle.Down.OutlineSize = 1.000000000000000000
      LookAndFeel.CloseButton.Circle.Down.OutlineAlpha = 255
      LookAndFeel.CloseButton.Circle.Hot.StartColor = 3487169
      LookAndFeel.CloseButton.Circle.Hot.StopColor = 3487169
      LookAndFeel.CloseButton.Circle.Hot.StartAlpha = 255
      LookAndFeel.CloseButton.Circle.Hot.StopAlpha = 255
      LookAndFeel.CloseButton.Circle.Hot.OutlineColor = 3487169
      LookAndFeel.CloseButton.Circle.Hot.OutlineSize = 1.000000000000000000
      LookAndFeel.CloseButton.Circle.Hot.OutlineAlpha = 255
      LookAndFeel.AddButton.Button.Normal.StartColor = 14340292
      LookAndFeel.AddButton.Button.Normal.StopColor = 14340035
      LookAndFeel.AddButton.Button.Normal.StartAlpha = 255
      LookAndFeel.AddButton.Button.Normal.StopAlpha = 255
      LookAndFeel.AddButton.Button.Normal.OutlineColor = 13088421
      LookAndFeel.AddButton.Button.Normal.OutlineSize = 1.000000000000000000
      LookAndFeel.AddButton.Button.Normal.OutlineAlpha = 255
      LookAndFeel.AddButton.Button.Down.StartColor = 13417645
      LookAndFeel.AddButton.Button.Down.StopColor = 13417644
      LookAndFeel.AddButton.Button.Down.StartAlpha = 255
      LookAndFeel.AddButton.Button.Down.StopAlpha = 255
      LookAndFeel.AddButton.Button.Down.OutlineColor = 10852748
      LookAndFeel.AddButton.Button.Down.OutlineSize = 1.000000000000000000
      LookAndFeel.AddButton.Button.Down.OutlineAlpha = 255
      LookAndFeel.AddButton.Button.Hot.StartColor = 15524314
      LookAndFeel.AddButton.Button.Hot.StopColor = 15524314
      LookAndFeel.AddButton.Button.Hot.StartAlpha = 255
      LookAndFeel.AddButton.Button.Hot.StopAlpha = 255
      LookAndFeel.AddButton.Button.Hot.OutlineColor = 14927787
      LookAndFeel.AddButton.Button.Hot.OutlineSize = 1.000000000000000000
      LookAndFeel.AddButton.Button.Hot.OutlineAlpha = 255
      LookAndFeel.AddButton.PlusSign.Normal.StartColor = clWhite
      LookAndFeel.AddButton.PlusSign.Normal.StopColor = clWhite
      LookAndFeel.AddButton.PlusSign.Normal.StartAlpha = 255
      LookAndFeel.AddButton.PlusSign.Normal.StopAlpha = 255
      LookAndFeel.AddButton.PlusSign.Normal.OutlineColor = clGray
      LookAndFeel.AddButton.PlusSign.Normal.OutlineSize = 1.000000000000000000
      LookAndFeel.AddButton.PlusSign.Normal.OutlineAlpha = 255
      LookAndFeel.AddButton.PlusSign.Down.StartColor = clWhite
      LookAndFeel.AddButton.PlusSign.Down.StopColor = clWhite
      LookAndFeel.AddButton.PlusSign.Down.StartAlpha = 255
      LookAndFeel.AddButton.PlusSign.Down.StopAlpha = 255
      LookAndFeel.AddButton.PlusSign.Down.OutlineColor = clGray
      LookAndFeel.AddButton.PlusSign.Down.OutlineSize = 1.000000000000000000
      LookAndFeel.AddButton.PlusSign.Down.OutlineAlpha = 255
      LookAndFeel.AddButton.PlusSign.Hot.StartColor = clWhite
      LookAndFeel.AddButton.PlusSign.Hot.StopColor = clWhite
      LookAndFeel.AddButton.PlusSign.Hot.StartAlpha = 255
      LookAndFeel.AddButton.PlusSign.Hot.StopAlpha = 255
      LookAndFeel.AddButton.PlusSign.Hot.OutlineColor = clGray
      LookAndFeel.AddButton.PlusSign.Hot.OutlineSize = 1.000000000000000000
      LookAndFeel.AddButton.PlusSign.Hot.OutlineAlpha = 255
      LookAndFeel.ScrollButtons.Button.Normal.StartColor = 14735310
      LookAndFeel.ScrollButtons.Button.Normal.StopColor = 14274499
      LookAndFeel.ScrollButtons.Button.Normal.StartAlpha = 255
      LookAndFeel.ScrollButtons.Button.Normal.StopAlpha = 255
      LookAndFeel.ScrollButtons.Button.Normal.OutlineColor = 11507842
      LookAndFeel.ScrollButtons.Button.Normal.OutlineSize = 1.000000000000000000
      LookAndFeel.ScrollButtons.Button.Normal.OutlineAlpha = 255
      LookAndFeel.ScrollButtons.Button.Down.StartColor = 13417645
      LookAndFeel.ScrollButtons.Button.Down.StopColor = 13417644
      LookAndFeel.ScrollButtons.Button.Down.StartAlpha = 255
      LookAndFeel.ScrollButtons.Button.Down.StopAlpha = 255
      LookAndFeel.ScrollButtons.Button.Down.OutlineColor = 10852748
      LookAndFeel.ScrollButtons.Button.Down.OutlineSize = 1.000000000000000000
      LookAndFeel.ScrollButtons.Button.Down.OutlineAlpha = 255
      LookAndFeel.ScrollButtons.Button.Hot.StartColor = 15524314
      LookAndFeel.ScrollButtons.Button.Hot.StopColor = 15524313
      LookAndFeel.ScrollButtons.Button.Hot.StartAlpha = 255
      LookAndFeel.ScrollButtons.Button.Hot.StopAlpha = 255
      LookAndFeel.ScrollButtons.Button.Hot.OutlineColor = 14927788
      LookAndFeel.ScrollButtons.Button.Hot.OutlineSize = 1.000000000000000000
      LookAndFeel.ScrollButtons.Button.Hot.OutlineAlpha = 255
      LookAndFeel.ScrollButtons.Button.Disabled.StartColor = 14340036
      LookAndFeel.ScrollButtons.Button.Disabled.StopColor = 14274499
      LookAndFeel.ScrollButtons.Button.Disabled.StartAlpha = 150
      LookAndFeel.ScrollButtons.Button.Disabled.StopAlpha = 150
      LookAndFeel.ScrollButtons.Button.Disabled.OutlineColor = 11113341
      LookAndFeel.ScrollButtons.Button.Disabled.OutlineSize = 1.000000000000000000
      LookAndFeel.ScrollButtons.Button.Disabled.OutlineAlpha = 100
      LookAndFeel.ScrollButtons.Arrow.Normal.StartColor = clWhite
      LookAndFeel.ScrollButtons.Arrow.Normal.StopColor = clWhite
      LookAndFeel.ScrollButtons.Arrow.Normal.StartAlpha = 255
      LookAndFeel.ScrollButtons.Arrow.Normal.StopAlpha = 255
      LookAndFeel.ScrollButtons.Arrow.Normal.OutlineColor = clGray
      LookAndFeel.ScrollButtons.Arrow.Normal.OutlineSize = 1.000000000000000000
      LookAndFeel.ScrollButtons.Arrow.Normal.OutlineAlpha = 200
      LookAndFeel.ScrollButtons.Arrow.Down.StartColor = clWhite
      LookAndFeel.ScrollButtons.Arrow.Down.StopColor = clWhite
      LookAndFeel.ScrollButtons.Arrow.Down.StartAlpha = 255
      LookAndFeel.ScrollButtons.Arrow.Down.StopAlpha = 255
      LookAndFeel.ScrollButtons.Arrow.Down.OutlineColor = clGray
      LookAndFeel.ScrollButtons.Arrow.Down.OutlineSize = 1.000000000000000000
      LookAndFeel.ScrollButtons.Arrow.Down.OutlineAlpha = 200
      LookAndFeel.ScrollButtons.Arrow.Hot.StartColor = clWhite
      LookAndFeel.ScrollButtons.Arrow.Hot.StopColor = clWhite
      LookAndFeel.ScrollButtons.Arrow.Hot.StartAlpha = 255
      LookAndFeel.ScrollButtons.Arrow.Hot.StopAlpha = 255
      LookAndFeel.ScrollButtons.Arrow.Hot.OutlineColor = clGray
      LookAndFeel.ScrollButtons.Arrow.Hot.OutlineSize = 1.000000000000000000
      LookAndFeel.ScrollButtons.Arrow.Hot.OutlineAlpha = 200
      LookAndFeel.ScrollButtons.Arrow.Disabled.StartColor = clSilver
      LookAndFeel.ScrollButtons.Arrow.Disabled.StopColor = clSilver
      LookAndFeel.ScrollButtons.Arrow.Disabled.StartAlpha = 150
      LookAndFeel.ScrollButtons.Arrow.Disabled.StopAlpha = 150
      LookAndFeel.ScrollButtons.Arrow.Disabled.OutlineColor = clGray
      LookAndFeel.ScrollButtons.Arrow.Disabled.OutlineSize = 1.000000000000000000
      LookAndFeel.ScrollButtons.Arrow.Disabled.OutlineAlpha = 200
      Align = alClient
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 4143160
      Font.Height = -12
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      TabOrder = 0
      ExplicitWidth = 734
    end
  end
  object ApplicationEvents: TApplicationEvents [3]
    OnModalBegin = ApplicationEventsModalBegin
    OnModalEnd = ApplicationEventsModalEnd
    Left = 48
    Top = 86
  end
  inherited ImageHint: TImageList
    Left = 144
    Top = 86
    Bitmap = {
      494C010102000800040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000EAE0D700EAE0D70000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D8D8FD008181FD004444FD002828FD002828FD004444FD008282FD00D8D8
      FD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DECEBE00A272460081420500804000008040000081420500A2744700DECE
      BF00000000000000000000000000000000000000000000000000000000007C7C
      FD002020FD001F1FFF001F1FFF002929FF002828FF001F1FFF001F1FFF002020
      FD007F7FFD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B48F
      6B008040000085480D00AC835B00C5A88C00C4A78B00AC835A0085480C008040
      0000B6926E0000000000000000000000000000000000000000005858FD001F1F
      FF001F1FFF001F1FFF002323FF00E6E6FF00E6E6FF002323FF001F1FFF001F1F
      FF001F1FFF005959FD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B48F6A008040
      0000A97E5500000000000000000000000000000000000000000000000000A87B
      520080400000B6926E000000000000000000000000007B7BFD001F1FFF001F1F
      FF001F1FFF001F1FFF002121FF00D0D0FF00D0D0FF002121FF001F1FFF001F1F
      FF001F1FFF001F1FFF007F7FFD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DDCDBC0080400000AA80
      5600000000000000000000000000B08962007F3F0100C9AE9500000000000000
      0000A87B520080400000DECEBF0000000000D6D6FD002020FD001F1FFF001F1F
      FF001F1FFF001F1FFF001F1FFF007575FF007474FF001F1FFF001F1FFF001F1F
      FF001F1FFF001F1FFF002020FD00D8D8FD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A172450086490E000000
      000000000000000000000000000098643200894E1500E6DACE00000000000000
      00000000000085480C00A2744700000000008080FD001F1FFF001F1FFF001F1F
      FF001F1FFF001F1FFF002A2AFF00FEFEFF00FEFEFF002A2AFF001F1FFF001F1F
      FF001F1FFF001F1FFF001F1FFF008282FD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000081420400AE865E000000
      0000000000000000000000000000986432009864320000000000000000000000
      000000000000AC835A0081420500000000004242FD001F1FFF001F1FFF001F1F
      FF001F1FFF001F1FFF003333FF00FFFFFF00FFFFFF003333FF001F1FFF001F1F
      FF001F1FFF001F1FFF001F1FFF004444FD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EBE1D80080400000C4A78B000000
      0000000000000000000000000000986432009864320000000000000000000000
      000000000000C3A5890080400000EBE1D9002828FD001F1FFF001F1FFF001F1F
      FF001F1FFF001F1FFF003E3EFF00FFFFFF00FFFFFF003D3DFF001F1FFF001F1F
      FF001F1FFF001F1FFF001F1FFF002929FD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000EAE0D70080400000C5A88C000000
      00000000000000000000C9AE95007F3F01009966340000000000000000000000
      000000000000C4A78B0080400000EBE1D9002828FD001F1FFF001F1FFF001F1F
      FF001F1FFF001F1FFF004848FF00FFFFFF00FFFFFF004747FF001F1FFF001F1F
      FF001F1FFF001F1FFF001F1FFF002828FD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000081420400AE865E000000
      00000000000000000000E5D8CD00B28C6700D7C3B10000000000000000000000
      000000000000AD855C0081420500000000004242FD001F1FFF001F1FFF001F1F
      FF001F1FFF001F1FFF005353FF00FFFFFF00FFFFFF005252FF001F1FFF001F1F
      FF001F1FFF001F1FFF001F1FFF004444FD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000A172440086490E000000
      0000000000000000000000000000D7C3B100D7C3B10000000000000000000000
      00000000000085480D00A2724600000000007F7FFD001F1FFF001F1FFF001F1F
      FF001F1FFF001F1FFF005D5DFF00FFFFFF00FFFFFF005C5CFF001F1FFF001F1F
      FF001F1FFF001F1FFF001F1FFF008181FD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000DCCCBB0080400000AB82
      5800000000000000000000000000B18B6400B18B640000000000000000000000
      0000AA80560080400000DECEBE0000000000D5D5FD001F1FFD001F1FFF001F1F
      FF001F1FFF001F1FFF006767FF00FFFFFF00FFFFFF006666FF001F1FFF001F1F
      FF001F1FFF001F1FFF002020FD00D8D8FD000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B38E68008040
      0000AB825800000000000000000000000000000000000000000000000000AA80
      570080400000B48F6B000000000000000000000000007878FD001F1FFF001F1F
      FF001F1FFF001F1FFF007171FF00FFFFFF00FFFFFF007171FF001F1FFF001F1F
      FF001F1FFF001F1FFF007C7CFD00000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B38E
      68008040000086490E00AD845D00C5A88D00C5A88D00AD845D0086490E008040
      0000B48F6A0000000000000000000000000000000000000000005656FD001F1F
      FF001F1FFF001F1FFF004E4EFF00F8F8FF00F7F7FF004C4CFF001F1FFF001F1F
      FF001F1FFF005757FD0000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DCCCBB00A172440081420400804000008040000081420400A1724500DDCD
      BC00000000000000000000000000000000000000000000000000000000007A7A
      FD001F1FFD001F1FFF001F1FFF002A2AFF002A2AFF001F1FFF001F1FFF002020
      FD007B7BFD000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000EAE0D600EAE0D60000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000D5D5FD007F7FFD004343FD002727FD002727FD004343FD008080FD00D6D6
      FD00000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000424D3E000000000000003E000000
      2800000040000000100000000100010000000000800000000000000000000000
      000000000000000000000000FFFFFF00FE7FF00F00000000F00FE00700000000
      E007C00300000000C7E38001000000008E310000000000009E39000000000000
      9E790000000000001E780000000000001C780000000000009C79000000000000
      9E790000000000008E71000000000000C7E3800100000000E007C00300000000
      F00FE00700000000FE7FF00F0000000000000000000000000000000000000000
      000000000000}
  end
  inherited BalloonHint: TBalloonHint
    Left = 240
    Top = 86
  end
  object menuConfig: TPopupMenu
    Left = 336
    Top = 86
    object mitemInspecionarSQL: TMenuItem
      Caption = 'Inspecionar SQL'
      OnClick = mitemInspecionarSQLClick
    end
  end
end
