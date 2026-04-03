object ViewMenu: TViewMenu
  Left = 0
  Top = 0
  CustomHint = BalloonHint
  Caption = 'Menu'
  ClientHeight = 441
  ClientWidth = 921
  Color = clWindow
  Font.Charset = DEFAULT_CHARSET
  Font.Color = 4143160
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnShow = FormShow
  TextHeight = 15
  object menuPrincipal: TCategoryButtons
    Left = 0
    Top = 0
    Width = 175
    Height = 441
    Margins.Left = 5
    CustomHint = BalloonHint
    Align = alLeft
    BorderStyle = bsNone
    ButtonFlow = cbfVertical
    ButtonHeight = 35
    ButtonWidth = 200
    ButtonOptions = [boFullSize, boShowCaptions]
    Categories = <
      item
        Color = clNone
        Collapsed = False
        Items = <
          item
            Action = act01Cadastro
          end
          item
            Action = act02Administrativo
          end
          item
            Action = act06Fabrica
          end>
        VisibleGutter = False
      end>
    Color = 9129216
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWhite
    Font.Height = -13
    Font.Name = 'Segoe UI Semibold'
    Font.Style = []
    HotButtonColor = 12615680
    Images = imagelistMenu
    RegularButtonColor = clNone
    SelectedButtonColor = 12615680
    TabOrder = 0
  end
  object cardpanelMenu: TCardPanel
    Left = 175
    Top = 0
    Width = 746
    Height = 441
    CustomHint = BalloonHint
    Align = alClient
    ActiveCard = cardCadastro
    BevelOuter = bvNone
    ParentBackground = False
    ParentColor = True
    TabOrder = 1
    OnCardChange = cardpanelMenuCardChange
    object cardCadastro: TCard
      Left = 0
      Top = 0
      Width = 746
      Height = 441
      CustomHint = BalloonHint
      Caption = 'Cadastro'
      CardIndex = 0
      ParentColor = True
      TabOrder = 2
      object cardpanelCadastro: TCardPanel
        Left = 0
        Top = 33
        Width = 746
        Height = 408
        CustomHint = BalloonHint
        Align = alClient
        ActiveCard = cardTabelas
        BevelOuter = bvNone
        Padding.Top = 5
        ParentColor = True
        TabOrder = 1
        object cardCadastros: TCard
          Left = 0
          Top = 5
          Width = 746
          Height = 403
          CustomHint = BalloonHint
          Caption = 'Cadastros'
          CardIndex = 0
          ParentBackground = False
          ParentColor = True
          TabOrder = 0
          object menuCadastroCadItem: TCategoryButtons
            AlignWithMargins = True
            Left = 5
            Top = 3
            Width = 200
            Height = 397
            Margins.Left = 5
            CustomHint = BalloonHint
            Align = alLeft
            BevelInner = bvNone
            BevelOuter = bvNone
            BorderStyle = bsNone
            ButtonFlow = cbfVertical
            ButtonHeight = 25
            ButtonWidth = 200
            ButtonOptions = [boFullSize, boShowCaptions]
            Categories = <
              item
                Caption = 'Empresa'
                Color = clNone
                Collapsed = False
                Items = <
                  item
                    Action = actCadEmpresaGrupo
                  end
                  item
                    Action = actCadEmpresa
                  end>
                TextColor = clSlategray
              end
              item
                Caption = 'Comercial'
                Color = clNone
                Collapsed = False
                Items = <
                  item
                    Action = actCadPessoaCliente
                  end
                  item
                    Action = actCadPessoaFornecedor
                  end>
                TextColor = clSlategray
              end>
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 4143160
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            HotButtonColor = 16765098
            ParentDoubleBuffered = False
            RegularButtonColor = clWindow
            SelectedButtonColor = clWindow
            TabOrder = 0
            StyleName = 'Windows'
          end
          object panelCadastroCadRelat: TPanel
            AlignWithMargins = True
            Left = 208
            Top = 5
            Width = 200
            Height = 398
            Margins.Left = 0
            Margins.Top = 5
            Margins.Right = 0
            Margins.Bottom = 0
            CustomHint = BalloonHint
            Align = alLeft
            BevelKind = bkFlat
            BevelOuter = bvNone
            Color = 16772574
            ParentBackground = False
            TabOrder = 1
            Visible = False
            object labelCadastroCadRelat: TLabel
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 190
              Height = 15
              CustomHint = BalloonHint
              Align = alTop
              Caption = 'Relat'#243'rios:'
              Color = 14737882
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 5131854
              Font.Height = -12
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              ParentColor = False
              ParentFont = False
              ExplicitWidth = 55
            end
            object menuCadastroCadRelat: TCategoryButtons
              Left = 0
              Top = 21
              Width = 196
              Height = 373
              Margins.Left = 5
              CustomHint = BalloonHint
              Align = alClient
              BorderStyle = bsNone
              ButtonFlow = cbfVertical
              ButtonHeight = 35
              ButtonWidth = 200
              ButtonOptions = [boFullSize, boShowCaptions]
              Categories = <>
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4143160
              Font.Height = -11
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              HotButtonColor = 16765098
              Images = imagelistMenu
              RegularButtonColor = 16772317
              SelectedButtonColor = 16772317
              TabOrder = 0
              Visible = False
            end
          end
        end
        object cardTabelas: TCard
          Left = 0
          Top = 5
          Width = 746
          Height = 403
          CustomHint = BalloonHint
          Caption = 'Tabelas'
          CardIndex = 1
          Color = clWindow
          ParentBackground = False
          TabOrder = 1
          object panelCadastroTabRelat: TPanel
            AlignWithMargins = True
            Left = 208
            Top = 5
            Width = 200
            Height = 398
            Margins.Left = 0
            Margins.Top = 5
            Margins.Right = 0
            Margins.Bottom = 0
            CustomHint = BalloonHint
            Align = alLeft
            BevelKind = bkFlat
            BevelOuter = bvNone
            Color = 16772574
            ParentBackground = False
            TabOrder = 0
            Visible = False
            object labelCadastroTabRelat: TLabel
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 190
              Height = 15
              CustomHint = BalloonHint
              Align = alTop
              Caption = 'Relat'#243'rios:'
              Color = 14737882
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 5131854
              Font.Height = -12
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              ParentColor = False
              ParentFont = False
              ExplicitWidth = 55
            end
            object menuCadastroTabRelat: TCategoryButtons
              Left = 0
              Top = 21
              Width = 196
              Height = 373
              Margins.Left = 5
              CustomHint = BalloonHint
              Align = alClient
              BorderStyle = bsNone
              ButtonFlow = cbfVertical
              ButtonHeight = 35
              ButtonWidth = 200
              ButtonOptions = [boFullSize, boShowCaptions]
              Categories = <>
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4143160
              Font.Height = -11
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              HotButtonColor = 16765098
              Images = imagelistMenu
              RegularButtonColor = 16772317
              SelectedButtonColor = 16772317
              TabOrder = 0
              Visible = False
            end
          end
          object menuCadastroTabItem: TCategoryButtons
            AlignWithMargins = True
            Left = 5
            Top = 3
            Width = 200
            Height = 397
            Margins.Left = 5
            CustomHint = BalloonHint
            Align = alLeft
            BevelInner = bvNone
            BevelOuter = bvNone
            BorderStyle = bsNone
            ButtonFlow = cbfVertical
            ButtonHeight = 25
            ButtonWidth = 200
            ButtonOptions = [boFullSize, boShowCaptions]
            Categories = <
              item
                Caption = '1.Localidades'
                Color = clNone
                Collapsed = False
                Items = <
                  item
                    Action = actTabContinente
                  end
                  item
                    Action = actTabPais
                  end
                  item
                    Action = actTabEstado
                  end
                  item
                    Action = actTabRegiao
                  end
                  item
                    Action = actTabCidade
                  end>
              end
              item
                Caption = '2.Auxiliares'
                Color = clNone
                Collapsed = False
                Items = <
                  item
                    Action = actTabCondPag
                  end>
              end>
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 4143160
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            HotButtonColor = 16765098
            ParentDoubleBuffered = False
            RegularButtonColor = clWindow
            SelectedButtonColor = clWindow
            TabOrder = 1
            StyleName = 'Windows'
          end
        end
      end
      object panelmenuCadastro: TPanel
        Left = 0
        Top = 0
        Width = 746
        Height = 33
        CustomHint = BalloonHint
        Align = alTop
        BevelOuter = bvNone
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        object lineCadastro: TPanel
          Left = 0
          Top = 32
          Width = 746
          Height = 1
          CustomHint = BalloonHint
          Align = alBottom
          Color = 12615680
          ParentBackground = False
          TabOrder = 1
        end
        object menuCadastro: TCategoryButtons
          AlignWithMargins = True
          Left = 1
          Top = 0
          Width = 745
          Height = 32
          Margins.Left = 1
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          CustomHint = BalloonHint
          Align = alClient
          BevelOuter = bvNone
          BorderStyle = bsNone
          ButtonFlow = cbfHorizontal
          ButtonHeight = 25
          ButtonWidth = 125
          ButtonOptions = [boGradientFill, boShowCaptions]
          Categories = <
            item
              Color = 16053492
              Collapsed = False
              Items = <
                item
                  Caption = '1.Cadastros'
                end
                item
                  Caption = '2.Tabelas'
                end>
              VisibleGutter = False
            end>
          Color = clWhite
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          HotButtonColor = 16765098
          RegularButtonColor = clWhite
          SelectedButtonColor = 16765098
          TabOrder = 0
          OnButtonClicked = menuSubMenuButtonClicked
          ExplicitLeft = 4
          ExplicitTop = -2
        end
      end
    end
    object cardFabrica: TCard
      Left = 0
      Top = 0
      Width = 746
      Height = 441
      CustomHint = BalloonHint
      Caption = 'Fabrica'
      CardIndex = 1
      ParentColor = True
      TabOrder = 0
      object panelmenuFabrica: TPanel
        Left = 0
        Top = 0
        Width = 746
        Height = 33
        CustomHint = BalloonHint
        Align = alTop
        BevelOuter = bvNone
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 0
        object lineFabrica: TPanel
          Left = 0
          Top = 32
          Width = 746
          Height = 1
          CustomHint = BalloonHint
          Align = alBottom
          Color = 8163695
          ParentBackground = False
          TabOrder = 1
        end
        object menuFabrica: TCategoryButtons
          AlignWithMargins = True
          Left = 1
          Top = 0
          Width = 745
          Height = 32
          Margins.Left = 1
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          CustomHint = BalloonHint
          Align = alClient
          BevelOuter = bvNone
          BorderStyle = bsNone
          ButtonFlow = cbfHorizontal
          ButtonHeight = 25
          ButtonWidth = 125
          ButtonOptions = [boGradientFill, boShowCaptions]
          Categories = <
            item
              Color = 16053492
              Collapsed = False
              Items = <
                item
                  Caption = '1.PCP'
                end>
              VisibleGutter = False
            end>
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          HotButtonColor = 16765098
          RegularButtonColor = 16772317
          SelectedButtonColor = 16765098
          TabOrder = 0
          OnButtonClicked = menuSubMenuButtonClicked
        end
      end
      object cardpanelFabrica: TCardPanel
        Left = 0
        Top = 33
        Width = 746
        Height = 408
        CustomHint = BalloonHint
        Align = alClient
        ActiveCard = cardFabricaPCP
        BevelOuter = bvNone
        Padding.Top = 5
        ParentColor = True
        TabOrder = 1
        object cardFabricaPCP: TCard
          Left = 0
          Top = 5
          Width = 746
          Height = 403
          CustomHint = BalloonHint
          Caption = 'PCP'
          CardIndex = 0
          ParentBackground = False
          ParentColor = True
          TabOrder = 0
          object menuFabricaPcp: TCategoryButtons
            AlignWithMargins = True
            Left = 5
            Top = 3
            Width = 200
            Height = 397
            Margins.Left = 5
            CustomHint = BalloonHint
            Align = alLeft
            BevelInner = bvNone
            BevelOuter = bvNone
            BorderStyle = bsNone
            ButtonFlow = cbfVertical
            ButtonHeight = 25
            ButtonWidth = 200
            ButtonOptions = [boFullSize, boShowCaptions]
            Categories = <
              item
                Caption = 'PCP'
                Color = clNone
                Collapsed = False
                Items = <>
                VisibleGutter = False
              end>
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 4143160
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            HotButtonColor = 16765098
            ParentDoubleBuffered = False
            RegularButtonColor = clWindow
            SelectedButtonColor = clWindow
            TabOrder = 0
            StyleName = 'Windows'
          end
          object panelFabricaPcpRelat: TPanel
            AlignWithMargins = True
            Left = 208
            Top = 5
            Width = 200
            Height = 398
            Margins.Left = 0
            Margins.Top = 5
            Margins.Right = 0
            Margins.Bottom = 0
            CustomHint = BalloonHint
            Align = alLeft
            BevelKind = bkFlat
            BevelOuter = bvNone
            Color = 16772574
            ParentBackground = False
            TabOrder = 1
            Visible = False
            object labelFabricaPcpRelat: TLabel
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 190
              Height = 15
              CustomHint = BalloonHint
              Align = alTop
              Caption = 'Relat'#243'rios:'
              Color = 14672346
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 5131854
              Font.Height = -12
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              ParentColor = False
              ParentFont = False
              ExplicitWidth = 55
            end
            object menuFabricaPcpRelat: TCategoryButtons
              Left = 0
              Top = 21
              Width = 196
              Height = 373
              Margins.Left = 5
              CustomHint = BalloonHint
              Align = alClient
              BorderStyle = bsNone
              ButtonFlow = cbfVertical
              ButtonHeight = 35
              ButtonWidth = 200
              ButtonOptions = [boFullSize, boShowCaptions]
              Categories = <>
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4143160
              Font.Height = -11
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              HotButtonColor = 16765098
              Images = imagelistMenu
              RegularButtonColor = 16772317
              SelectedButtonColor = 16772317
              TabOrder = 0
              Visible = False
            end
          end
        end
      end
    end
    object cardMenu: TCard
      Left = 0
      Top = 0
      Width = 746
      Height = 441
      CustomHint = BalloonHint
      Caption = 'Menu'
      CardIndex = 2
      TabOrder = 1
      object panelMenu: TPanel
        AlignWithMargins = True
        Left = 30
        Top = 30
        Width = 686
        Height = 381
        Margins.Left = 30
        Margins.Top = 30
        Margins.Right = 30
        Margins.Bottom = 30
        CustomHint = BalloonHint
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        object imageMenu: TImage
          Left = 0
          Top = 0
          Width = 686
          Height = 310
          CustomHint = BalloonHint
          Align = alClient
          AutoSize = True
          Center = True
          Picture.Data = {
            0954506E67496D61676589504E470D0A1A0A0000000D49484452000002000000
            02000806000000F478D4FA000000097048597300000EC300000EC301C76FA864
            0000001974455874536F667477617265007777772E696E6B73636170652E6F72
            679BEE3C1A0000342C4944415478DAEDDD099C1C659980F1B77A667290A04000
            0D7821BA0A5957D0A8489239028A22AE2212C05D4439972B0A2B448E642A0984
            48942B78702B888BE1D2250B4692CC4C1282080882844304E40A843B909063A6
            6BDF6F7A92103229325353FD567DF5FC7FDB991ED64CBFDDE9A97AAABBBA2A10
            0000503881F5000000A0FA080000000A88000000A080080000000A88000000A0
            80080000000A88000000A080080000000A88000000A080080000000A88000000
            A080080000000A88000000A080080000000A88000000A080080000000A880000
            00A080080000000A88000000A080080000000A88000000A080080000000A8800
            0000A080080000000A88000000A080080000000A88000000A080080000000A88
            000000A080080000000A88000000A080080000000A88000000A080080000000A
            88000000A080080000000A88000000A080080000000A88000000A08008000000
            0A88000000A080080000000A88000000A080080000000A88000000A080080000
            000A88000000A080080000000A88000000A080080000000A88000000A0800800
            00000A88000000A080080000000A88000000A080080000000A88000000A08008
            0000000A88000000A080080000000A88000000A080080000000A88000000A080
            080000000A88000000A080080000000A88000000A080080000000A88000000A0
            80080000000A8800008AEAA2BBEAE4E537075B8F616AC7C54B65CC980EEB3100
            0B04005024615BBD4874B85EDB432F438565805BF93FAB973F88947E2161FD5F
            AC0702AAA5E8BFFC4031847F7A97C8CACB75E5BF9FF5281916E9E552D96AF9F1
            3276EF95D6C30069230000DF75AEFC57CCD36B9FB41E25275A45B6D94BC261AB
            AC0701D2440000BE0BDBAE63CBBFC7A64BD838D67A08204D0400E0B3CA7BFE6D
            D663E450BB3E6E9F90B0E921EB4180B4100080CFC2D6ABF4CFFFB41E23A7CE96
            B0719CF510405A0800C06761EB33FAE776D663E4D45F34003E6D3D0490160200
            F095FB9CFFE23756E8B592F52839F5A206C036D64300692100005F55F6FE7FCD
            7A8C1C5BA10130D07A08202D0400E02B02202902005E2300005F1100491100F0
            1A0100F88A00488A0080D70800C0570440520400BC460000BE2200922200E035
            0200F0150190140100AF110080AF0880A40800788D00007C4500244500C06B04
            00E02B02202902005E2300005F1100491100F01A0100F88A00488A0080D70800
            C0570440520400BC460000BE2200922200E0350200F0150190140100AF110080
            AF0880A40800788D00007C4500244500C06B0400E02B02202902005E2300005F
            1100491100F01A0100F88A00488A0080D70800C0570440520400BC460000BE22
            00922200E0350200F0150190140100AF110080AF0880A40800788D00007C4500
            244500C06B0400E02B02202902005E2300005F1100491100F01A0100F88A0048
            8A0080D70800C0570440520400BC460000BE2200922200E0350200F015019014
            0100AF110080AF0880A40800788D00007C4500244500C06B0400E02B02202902
            005E2300005F1100491100F01A0100F88A00488A0080D70800C0570440520400
            BC460000BE2200922200E0350200F0150190140100AF110080AF0880A4080078
            8D00007C4500244500C06B0400E02B02202902005E2300005F1100491100F01A
            0100F88A00488A0080D70800C0570440520400BC460000BE2200922200E03502
            00F0150190140100AF110080AF0880A40800788D00007C4500244500C06B0400
            E02B02202902005E2300005F1100491100F01A0100F88A00488A0080D70800C0
            570440520400BC460000BE2200922200E0350200F0150190140100AF110080AF
            0880A40800788D0040754D6A1D25653954AF8DD6CB767AA9B51EC9D84ABDFC53
            2FB3444ABF90B07E519FFD6402202902005E2300501D9D2BA395978B44FB598F
            92611DFA2B395DA47C92844DED897F1A0190140100AF110048DFD45BDF2D2BEA
            E6E9B57FB31E251F82FF939D9FFF9A8C19D391E8C71000491100F01A0180F485
            6DBFD32DFFAF598F913367E9CAE7D4443F8100488A0080D70800A46BE2DC3D24
            2ACDB61E2387566A347D5CC2A6277AFD130880A40800788D0040BAC2D619FAE7
            FED663E45334510320ECF55F2700922200E0350200E90A5B5FD23FB7B21E239F
            82DB246C18D9EBBF4E00244500C06B0400D213B60CD6A7D8EBD663E4D8D3BA02
            7A7FAFFF360190140100AF110048CF99B3DF23AB6B9FB31E23C75ED515D096BD
            FEDB0440520400BC4600203D04405204802D02005E2300901E02202902C01601
            00AF1100480F01901401608B0080D70800A48700488A00B04500C06B0400D243
            00244500D82200E0350200E921009222006C1100F01A0180F41000491100B608
            00788D00407A0880A408005B0400BC4600203D04405204802D02005E2300901E
            02202902C0160100AF1100480F01901401608B0080D70800A48700488A00B045
            00C06B0400D24300244500D82200E0350200E921009222006C1100F01A0180F4
            1000491100B60800788D00407A0880A408005B0400BC4600203D04405204802D
            02005E2300901E02202902C0160100AF1100480F01901401608B0080D70800A4
            8700488A00B04500C06B0400D24300244500D82200E0350200E921009222006C
            1100F01A0180F41000491100B60800788D00407A0880A408005B0400BC460020
            3D04405204802D02005E2300901E02202902C0160100AF1100480F0190140160
            8B0080D70800A48700488A00B04500C06B0400D24300244500D82200E0350200
            E921009222006C1100F01A0180F41000491100B60800788D00407A0880A40800
            5B0400BC4600203D04405204802D02005E2300901E02202902C0160100AF1100
            480F01901401608B0080D70800A48700488A00B04500C06B0400D24300244500
            D82200E0350200E921009222006C1100F01A0180F41000491100B60800788D00
            407A0880A408005B0400BC4600203D04405204802D02005E2300901E02202902
            C0160100AF1100480F01901401608B0080D70800A48700488A00B04500C06B04
            00D24300244500D82200E0350200E921009222006C1100F01A0180F410004911
            00B60800788D00407A0880A408005B0400BC4600203D04405204802D02005E23
            00901E02202902C0160100AF1100480F01901401608B0040CF9C396FA8ACEED8
            4357AD9FD2EF76D04BAD5E7F5482689E44D14D1236B55B8FF8560400D2430024
            4500D82200102F6CD942FF6C1429E94A3FD28BEC14F3BF7E46FF37DFD708B8CE
            7AEC350800A48700488A00B04500607DE72C1C284B578E78CB0ADF6DE9D7F4F0
            A79CADCFAB71D677C52100901E02202902C0160150743366D4C8435BEF2251CD
            9E12457BEA7F19A99701897F6E20874A73E315D6778F00407A0880A408005B04
            40E144814C9AF7AF12C9685DE1BB2DFC06BDBC2B851B5AAEB7F541099B5EB4BC
            B7C50B8049ADA3A42CDFD16BA3F532542FFDAD4732A64F44794C9F0A7F10295F
            A44FC847FBEC271300491100B608802208176C2741FB085DE9BB2DFCBDF5F2BE
            AADC6E10FC409A1B7E6279D78B1300536F7DB7ACA8BB5CAF7DC37A940C5BAD97
            691ABDE3250CCA897F1A01901401608B00F05178DBB622AB740330705BF86E43
            F0C346932CD0E7D728CB87A2180170D6FC2D6565C77CBD36CC7A949CB85623E0
            C0C4114000244500D822007C306DD62059D6EFF37A4DB7F04B7A8976D5EB25EB
            B1C47D2A206CACCEAB0D1B518C00085B6FD63FBF6C3D46AE04C1E9D2DC7066A2
            9F4100244500D82200F2E8829BFBCBCB033FDFB5A7BEDBC2FFAC747E1E3F735E
            D3E7D7169603F81F00135BBF2C91DC6C3D460E2DD7DF998F4A38F2D95EFF0402
            202902C01601900761549252CBAE12D58C94281AA1FF652F4967C7BDBE76AF3E
            BF76B51CC0FF0008DB7EA715F835EB31726A9C3E41CFEEF5DF26009222006C11
            005935B96D2729AFDD53BF512FBDFF3D31135D2D61D37F5A4EE07900448106C0
            EB7A6590F5243975AB2E00BFD8EBBF4D00244500D82200B2226C79AF04C1A8AE
            3DF5BFA4970F588F945C7088840D579A4E60FD10A46ACAEC21B2AAD6F4739639
            F7882E003FD6EBBF4D00244500D82200ACFC68C1E6F2E6EACFC9BA1DF7DC11F7
            7C5A5F455257DA5E4EAB5F6C39844F0FE886CE98F34169AF79C27A8C1C5BAC0B
            C0ED7AFDB70980A408005B0440B584776D26F2FAEE92BD3DF5D3728F3EB73E65
            3D0401803804802D02C0160190960D0FB1EB3E0F5FA483B29DA5CFAD53AD8720
            00108700B04500D82200FA5238FFC32265B775EF56F86EDFA2775B8F64A6546E
            9409A3DBACC72000108700B04500D822009258B7C27727D0717BEBF77E59E297
            D765E8E02172D4F0D5D6831000884300D822006C11003DE10EB11BAC6EE8DA53
            DF6DE17FC87AA48CFA9D3EAFF6B51EC22100108700B04500D82200E2842D83F5
            CFDDC4DF3DF553121D2D61D32FACA770FCFEC722009222006C1100B60880B73A
            67E14059BAF2D312944674EDB8E74E955B673D56FED4EC28E1A8C7ACA7700800
            C421006C1100B68A1D001BEEA9EFDECB1F603D56CE3DA4CFA99DAC8758830040
            1C02C0160160AB7801B0FE9EFAEE92C343EC665974BE844DDFB79E620D020071
            08005B04802DFF03E0CC7943A5BD3CB26BC7BDBDF5627A7A5AEF05FA183737DE
            623DC6BA717C4600244500D822006CF9170053E66D23ABCB8D5D2B7CF792FECE
            D62315C80A91C143241CBEDC7A90350800C421006C1100B6F21F00D3660D9265
            FD3E2FC539C46E8605B3246CF892F514EB4D643D40AA0880A408005B0480AD7C
            06C0A4B64F4839DA5F2A07DFF9AC5E6AAD4782B8B5ED89D2DC78AEF518EB8FE4
            3302202902C01601602B5F0110B6ECA28BF4E95279691F99531A2661FD22EB29
            DE8A00401C02C01601602B3F0130B1ED3F248A2ED16BF998B7789ED4E7D207AD
            87783B02007108005B0480AD7C0440D8B29B2ECADD8965FA598F828DBA589F4B
            47590FF1760400E21000B608005BD90F80B0A55617E37F178EBB9F71C17E1236
            DC603DC50653590F902A02202902C01601602B0701D0F60D91E87AEB3110AB5D
            06ACDE5A7EF885CCFD2E1200884300D822006CE520005A6FD43FBF6E3D0662CD
            D7E751BDF510DD2100108700B04500D8CA4300B8DFAFF7588F81184170BA3437
            9C693D46B7A3590F902A02202902C01601602B0F01B04CFFDCCC7A0CC4289587
            CB84D1775B8FD11D02007108005B0480AD3C04C043FAE7C7ACC7C0462D116918
            2A6150B61EA43B0400E21000B608005B390880B6E922D171D66360A37EADCFA1
            83AD87D81802007108005B0480AD1C04803B7D6FC783C23100322A3A58C2A65F
            5B4FB1310400E21000B608005BD90F00276CB95017E5C75A8F810D9445EA864A
            386289F5201B4300200E01608B00B095930058B895C8AABBF4DA0ED6A3E0AD82
            BB256C186E3D45EC84D603A48A00488A00B04500D8CA47003893E67E52CAA585
            C22702322438430360BCF514B1135A0F902A02202902C01601602B3F01E04C6C
            3B40A2E86ABD56633D0A5449EA6542E37CEB31E21000884300D822006CE52B00
            9C896D8768045C2E6EF5034B4B65E8E0ADE5A8E1ABAD07894300200E01608B00
            B095BF007026B61DAB11305D7C5FBE67DB0DFADCD9CF7A8877E2F7138400488A
            00B04500D8CA67003861CBE1BA78BF487825C04620474A73E325D663BCF3983E
            23009222006C1100B6F21B00CEC4D68325922B847D020CD47E50C2914F5A4FF1
            4E0800C421006C1100B6F21D004ED83646A473C7C05AEB510A64913E6F86590F
            B1290800C421006C1100B6F21F00CEC4D683241277343ADE0EA88E73F57973A2
            F5109B8200401C02C0160160CB8F0070C2D663F4CF9F5A8F510CC15E1236FCD1
            7A8A4D9AD47A80541100491100B608005B1E0540DBEE22D16CBDE6C7FDC9AEE5
            FA380F91B06985F5209B8200401C02C0160160CB8F00085BF6D145FD6F85A304
            56C32DFA9CD9DB7A884D4500200E01608B00B095FF00A87C12E032BD56673D4A
            2104C1F7A5B9E17CEB3136795CEB01524500244500D822006CE53B0026B67D4F
            A2E81C61E7BFEAA9297F5CC68F7ED87A8C4D4500200E01608B00B095D3008802
            09DBA6EA9593AD27299827F4F992AB33321200884300D822006CE52F00C296DA
            AE23001E6A3D4A01FD5C9F2FC7580FD1130400E21000B608005BF90A8069B306
            C9B2FED7EAB52F5B8F524841F9EBD23CFAF7D663F46864EB01524500244500D8
            22006CE52700A6CCDB4656453789449FB31EA5A056CBC0DA21326EE4EBD683F4
            0401803804802D02C0563E026072DB0ED211DDA2D73E663D4A81B5EA73A5C97A
            889E2200108700B04500D8CA7E004C6AFD8C9465A65EDBD67A94628B4E91B069
            AAF5143D4500200E01608B00B095ED0008DBBEA82B9EEBF4DAE6D6A320DA5503
            E05EEB297A8A00401C02C01601602BBB0110B61DAA2B1DB7B73F67F9B3F79C84
            0DBA9C0C22EB417A8A00401C02C01601602B8301E03EE3DFDAAC8BEE66EB49B0
            46F42BDDFAFF8EF514BD4100200E01608B00B095AD00A87CC6FF677AED08EB51
            F016817C4B9A1BFFC77A8CDE8DEE3302202902C01601602B3B0150F9B774EFF7
            7FC17A14ACA72C12BD47C2A617AD07E90D02007108005B0480AD6C04C01973B6
            D7E5D84D7A6D57EB51F076C11D1236EC663D45AFA7B71E205504405204802D02
            C0967D004C9AFB492997DCC7FCDE67FD60A05B93F43992DBFD310800C421006C
            1100B66C03206CF9BA2EA2AFD66B9B593F10D8986084840D0BADA7E8F5F4D603
            A48A00488A00B04500D8B20B004EE59B07AF8844DB4AD8D46E3D486F11008843
            00D822006C553F0066CCA89145DB9CAF8BE663ADEF3CDED10C7D7E1C603D4412
            0400E21000B608005BD50D80B065B02E92DDC7C9F6B1BEE3D814C16112365C6E
            3D45A27B603D40AA0880A408005B0480ADEA0540B8E00322ED6E67BF4F58DF69
            6C9248FFEF0312363D6D3D48120400E21000B608005BD50980B065375D14DFA8
            D7DE6B7D87B1C9EED7E7C6BF590F911401803804802D02C08E3BAEFB59FAF89F
            96EAAD4C6C3B40A2E80ABD667FBC01F4C4347D6E9C6C3D44520400E21000B608
            001B4B25281F2ACDA3AF4FEF26D61ED37F82F8BE1CF65150DE539F1F73ACC748
            7C37AC07481501901401608B00A8BEBFEACAF99B12363D9ADA2D842D0374D17B
            995EFB96F59D45AF2C93AD960F91B17BAFB41E242902007108005B044075FD5A
            64F051120E5F9EDA2D840BF4F7A9FDF77A6DB8F59D45AFCDD4DFCBAF5A0FD117
            0800C421006C1100D5B15282609C34379C9FEAAD4C6ADB55CA915BF9BFDFFA0E
            2389E878099B2EB49EA22F1000884300D82200D2F7942ED0C7E802FD4FA9DE4A
            D872A02E6EDD67C6D9D92FF7A28FA6FA1651151100884300D82200D2D5225277
            A0842396A47713ECECE799C7F577F2C3D643F415BF9F9004405204802D02201D
            EE202E67CBCE2F9C2663C674A4762B3F5AB0B9BCD97195DED6D7ACEF30FA4AF4
            53DDFA3FCE7A8ABE4200200E01608B00E87BFA7844DFD185F8EF52BD9570FEBF
            8874B8DBD8C9FA0EA30F05F2EFD2DC7893F5187D77777C4600244500D82200FA
            5470B748D97DC4EF89546F266CDB5B23C39DC6770BEB7B8C3EB54AFF5D87E8F3
            E70DEB41FA0A01803804802D02A0EF5C25EFEA77949CB8FB9BE9DD4414C8C479
            274B144D114EE3EBA1608E840D7B5A4FD1A7F7C87A80541100491100B60880E4
            96EA8AF928DD6ABB26D55BA99CC9CF1DD2F79BD677182909E464696E9C663D46
            DFDE259F1100491100B6088064FEA22BFF0352FFC85638FFC35DEFF773263FAF
            953E2961FD7DD653F42502007108005B0440EF5D2C5B2D1F9BFAE15A27B67E59
            2271EFF7F7FEDF0979A0CBC286ED759519590FD2970800C421006C11003DB754
            176B47E8C27A46BA37C3FBFD0573B9FE2E1E663D445F2300108700B04500F4CC
            5D52D371A08CDFE31FA9DE4AE571FDA55EDBD7FA0EA35A8203D28F4A837B653D
            40AA0880A408005B04C0A6712FCB4E17D9E6240987AD4AF596C2968FEB62F306
            E1F3FD45D221D26F5B09777FD97A90BE4600200E01608B007867EEC03E874BD8
            745DEAB754399EFFA57A6D90F59D4655DDAEBF87BB5B0F910602007108005B04
            40BC3BA5263840C6373C9EEAAD842DB5FAE719BAB81C677D8761200842696E98
            683D462A77CD7A80541100491100B60880EE95F5F263193AF874396AF8EA546F
            296C79AF48E91A91A8C1FA4EC348A9BC9B4C187D87F518692000108700B04500
            6CE8F9AE63F9FF21F55B0ADBEAF5B6DC0184865ADF69987959765EB26DAA278D
            324400200E01608B0058DF8DD2AFFD083975CF97D2BD99CE8FF88D952872477D
            ABB3BED330758DFE0E1E643D445A0800C421006C1100156F4A109C22CD0DE7A7
            7E4B536F7DB7ACA8BB5CAF7DC3FA4E230BA2EF4AD8F44BEB29D24200200E0160
            8B007067F0ABE9F80F193FFAE1D46F6AD2DC4F4BB974AD5EDBC1FA5E23132291
            DAF74938F259EB41D24200200E0160ABC80150BDCFF63B61DB917A937A7BD2CF
            FA8E2333EED5DFBF5DAD8748130180380480ADA20640F576F4FBD182CDE5CDF6
            8BF5DA81D6771A1BF5903E1F0E16299DA15FF7AADECD0653256C38C5FACEA77A
            0FAD0748150190140160AB880150A51DFDC47DC46F175D04FE56AFFD8BF59DC6
            465D2A32F87B120E5F5E89B58E5B35023E57955B0E64B43437B6583F00E9DE45
            9F1100491100B68A1400D5DBD1CF09DBBEAD2B929FEBB5CDACEF38BAF5BAAE9E
            FE4BB7C07FB3DE7FADECA43957AF7D2AE5DB5F265B2D1F92FAD9248D11008843
            00D82A480004778B94BE25E1A84752BFA9CA637291F0927F96FD45E3EC00099B
            1EEDF6FF3B65DE36B2AADC26A99E8F21F8BDC6C7D7AD1F88B41100884300D8F2
            3D00DA3BDF671D3A6852EA47F4EB7C3C5A86EBEDB903FBEC687DC7D1ADCA8E9F
            5B2D3FF91DB7BCC396F7E9BFE57CBDF6A1542609E418696EFCB9F50392360200
            7108005B3E07C0835292436442E39DE9DFD4DA03FB9C2DECE59F553D3FA953D8
            F2115D85CD93548ED458B3A384A31EB37E50D24600200E0160CBC700705B7997
            C8A09527CA497B2D4BFDD6A6CC1E22AB6A7FA9D7F6B1BEE3D898E00EA991837A
            7552A7B0E55FF5EFB7EAB5217D38D023FA7BF731EB47A51A0800C421006CF916
            004FE812E7D0AAED593DA9759494C5ED44F63EEB3B8E6E9575153445BF4CD42D
            FFF65EFF9449AD9FD19F345BAFBDAB8FE69AAEBF7763AD1F9C6A2000108700B0
            E553005C25036B8F9571235F4FFD962AA7EF3D5D176F7AD16D4B64D15322D1B7
            75C5DFDA273F2D6CDB5D7FDE1FF5DAA0E43F2CF88A840D379B3E3A554200200E
            0160CB8700784E973247EA56FF4D55B9B5CAEFFCAFF5DA48E3FB8D8D0AAE17A9
            3B52C2DD5FEED31F3BB1F50B12897B9EF54FF05356CAA09543AAF2F654061000
            884300D8CA7B005C2BFDDA8FAECA417D9C89ADFBEB0AC07DC4AFF78F19D2B45C
            82E0D4548FF530B1755F7D0ECCD06BB5BDFB01D1D51236FDA7CDC3537D0400E2
            1000B6F21A002F741DC4E586AADC5AE57EFE54AF1566C19D437FD695EB7F6CF4
            B3FD7D296CF98E3EFFDC191D7BB17E2B7D4EC2FA3F57FDD1314200200E01602B
            8F0170B36E7C1D51B533A885F33E2B52BE5AAF7DA4CAF7139BA6AC970BAB7652
            A73526B61D2B517461CFFE52709E46EB09D57D786C1100884300D8CA5300BCA4
            5B78DFD72DBC5F57E5D666CCA89145DB9CA28BB066E9F5CBBD48D993FAEF73B0
            AE54E799DC7AD8729CDEFEB9B269CF8F9B64E8E0FDAA7240AA0C2100108700B0
            959700B856A4EE3809472CA9CAA332B96D07E988AE1476F4CBB0C89D64E9BF34
            085F351D236C1BADB3FC42AF7D7423FF8B37742D38499A1B7EACABC3C8745603
            0400E21000B6B21E00FA6F1B1C5BB5F7FA3BEF53DBA1BA403F4FAF6D5EB5DB44
            4FE8F32D18ABCF892BAD07592B8C4A12B47D4522772AE1C09DF9D1BD22F0B43E
            8F168A0CFC8D84BB2DB51ED10A0180380480ADAC0680DB52FAB548BFEFF7F947
            B936A6720218B787FFBE55B93DF442709BD4B41F22E3F7F887F524D8340400E2
            1000B6B218008FE9FAFF28099B6657ED5108DBBEA8B779855EEBFD7311695A21
            41104A543F4DC2A06C3D0C361D0180380480AD2C05805BB05FAA2BE2FFD695FF
            1B55B9F7E72C1C284B574DD56BC78BEFCBAAFCBAB3EB887E0F590F829EF3FB97
            8A00488A00B0959500F89B48E9B0AA7E3EBA727CF7ABF45A214ECA9243EDBAE2
            FF89C8B613AAFAF13EF42902007108005BD601B05A17F2E75475217FD15D75B2
            F88DF17AED14E1E37D59B5484AE56FCB84D1775B0F82640800C421006C5906C0
            EDBAD57FB86EF52FAADABDAD9CDAF5577AED5355BB4DF444E554CE32F8040987
            2FB71E06C91100884300D8B20880D724084E93A8FEE755DBA1CB9DBD2F288D93
            289AA0DFF5ABCA6DA2A79ED0F5FF77FBECEC7DC80402007108005BD50E8099BA
            903F5A17F24F57ED1E4E6EDB493A22B7D5FF99AADD267AA2B2D53FB0F6075539
            9533AA8A00401C02C056B502E01FBA9C3F4E57FC7FA8DE5D8B0209E71DA15FDD
            A15A37ABDEEDA2079E90A07CB8348F9E633D08D24100200E01602BED00E8DAC9
            4F425DF9AFA8DABDEA3C94AF5CA1B7DD50B5DB444F74BDD75FC58F7CC2040180
            380480AD14032068931A395AC6373C58B57BD37948D679C74B144D11B6FAB3EA
            517D6E1C6676021F54150180380480AD3402E079FDB53F59C2FAABAA7AF293C9
            7376948E9A4BF55A63D56E133DC1567F011100884300D8EACB00A81CBFBF5FFB
            0972EA9E2F55ED1E54F6F077E7663F53BF1B54B5DB454FB8C33B1FC61EFEC543
            00200E0160ABAF02E0AF5292A36542E3ED559DBEF2B9FECBF4DA67AB7ABBD854
            95C33B0F5A79A29CB4D732EB61507D0400E21000B69205C0B459836479FF2375
            EB7BBA6EDDB5576D6A7734BFE7969DAAB77BAAF0B9FEACBA5FB7FA8FD4E7C59F
            AC07811D02007108005BC902C04238EFDF74C3D29DB98FA3F96553E5931F5BBD
            D92C63F75E693D0C6C1100884300D8CA4F0084776D26F246B35E3B5138867F46
            056D2225DDEA1FF588F524C80602007108005BF9088049731BA45CBA4838735F
            56BD2A41104A543FBD6A8777462E1000884300D8CA76009C357F4B59D93155AF
            1D21BE2F4BF2ABFA8777466EF8FD4B4B00244500D8CA6E004C6CDD5F22F9A95E
            DBC67A14746BB104E5E3A579F4F5D68320BB0800C421006C652F002A87F1FDB9
            6E55EE653D0ABAD575409F012749B8DB52EB61906D0400E21000B6B213009D07
            F4094ED0D54B281CC637ABEEED7AB99F8FF661931000884300D8CA4600842DBB
            E9A242B7FA6517EB51D0ADD775C53F41BF5E58D5E33D20F70800C421006CD906
            40D8B2852E2226EAB563F55263FD60A05B33456A8F9570E493D683207F0800C4
            2100ECB88F6E9D21CD0D3F31B9F5CA4E7E17EAB56DAD1F0874EB1FBAF43E5E9A
            1B6FB11E04F94500200E01507DABF5728548DD7809472CA9FAAD4F6EFBA87444
            6EEFFE2F583F10E856E5487E22A1844D2BAC8741BE11008843005497FBCCF609
            BA607FB4EAB77CCEC281B274E5385D24FC50BFEB6FFD40A05BAD52131C23E31B
            1EB41E047E2000108700A88AE00E91F20F74C5BFC0E4E627B67EB9EBE5FE0F5B
            3F12E8D6620DC313F5F9718DF520F00B0180380440BA1ED1DFC0D3A5B9E13AFD
            558CAA7EEB61CB87F476CFD56B5FB77E20D02DF776D074910113F94C3FD24000
            200E01908E972408A649B4F5B9120E5B55F55B0F1FE827C18B474B149DA1DF0D
            B67E30D0AD16DDEA1FAB5BFD7FB31E04FE2200108700E85BCB74A17E9E0CACFB
            918C1BF9BAC904135BBF2A919C27BCDC9F554FEB62F934091BAEB41E04FE2300
            108700E81B953DFBEB4AA19C56BFD86482C97376948E1AB7E2DFC7FAC140B7DE
            D438BC40BF9EA15BFD6F580F8362200010870048C6BDAF7F9DD4E816DDF886BF
            9B4CB06EEF7EBDC800EB0704DD9AA9CF91B1FA1C79DC7A10140B0180380440EF
            CD9652F9873261F4DD6613540EE6F363BDF601EB0703DD5AA48DF83DDDE29F6D
            3D088A8900401C02A0E7FEA60BF55374A13ED36C82B06517FDD53E5FAFD55B3F
            18E8D66BBAE49D28EF1D7CA11C357CB5F530282E02007108804DF74FFD759AA2
            EBDC4B250CCA26134C993D4456D5BA93C270ECFE6C72CF8BABA5AEFD24396DCF
            E7AD87010800C42100DED962FD2D9AAC5B73979A6DCD5D74579D3CB7EC188922
            77E29E775B3F20E84E30472F274A587F9FF524C01A0400E210001BF7924874A1
            0CACFB89D947FA9CB0654FFD35767BF70FB37E40D0AD8775293B5E9A1BAFB51E
            04783B02007108800DB973AFFF4C06B49F253FFCC26B6653842D1FEF3A8ADF97
            AC1F1074CB0562A85F7F216153BBF53040770800C42100D6794317E8EE2C7953
            7581FEAAD9149DEFF3D79CA4BFBA27E877FDAC1F146CA0EB6C8ED169FA3C79D1
            7A18200E0180380440E7D1FBE432A96B9F62BAE35678D766122C3B5EA2E814E1
            7DFEAC721FFDFCBE4C18FD80F520C0A6200010A7C801E08ED1FF4BD3A3F73961
            5492A0ED108964B27EB7BDF583826EDDA95BFC27EB167FABF520404F10008853
            C400A8ACF86B3B26C9E97B3C633A496507BF697A6D17EB0705DDB2FFE8279000
            018038450A00F7DEED2F456ACF9070E493A6934C6EDB493A3A3FD2B7BFF58382
            6E55CEE6B8E5B2F364ECDE2BAD87017A8B00409C220480DBE2FFAD483449C2A6
            474D273963CEF6FA7C7507F2394C38904F162DD7E7C974F34F80007D8400401C
            9F03C06DB9FD4A17E89375C5FFB4E924D3660D92E5038E93283A4DBFDBDCFA81
            C106BA8EE0571A67BA3F08D0C70800C4F13100DCA9562FD785F954F38579E711
            FCDE385C2209F5BB6DAD1F1874EB468DC45335121FB21E04E86B0400E2F81400
            9503F848FFB325DCFD65D349DC9EFD32EF409DC7BDCFFF11EB0706DD9AA78BC7
            53246C58683D0890160200717C0880CA217BFBD79E2FA78C7AC57896357BF69F
            ADD776B51E05DDBABFF3DC0E1CBA17054000204E9E03E085AE43F69E9B891DB6
            26CD1D21E5D214E114BD59F5A02E0D9BA5B9E13A5D2C46D6C300D54000204E1E
            03E0297D564F93CDFB5D2A27EEFE66956F7B43935A3F2365717BF6EF633D0ABA
            55F92CFFCECF5F2663C674580F035413018038790A80FBF4E9FC53D96AD9AF32
            F1D9EC759FE5FFA6F8FE7B964FCF747D96FF179978BE0006FC5E30110049E520
            0082DB24887E24CD0D3333F1D26DB8E00322EDEEE37C7C963F9B2A07F1D9BCEE
            824CBC42041822001027AB01E03E977DB394CA67C884D177983D3AEBDDD77943
            657587AEF8832384B3F465D12BBAB43B5706D49E27E346BE6E3D0C90050400E2
            642D00DC67F87F2335C18F657CC3DFAD1F9C4E53E66D23ABCA3FD06BC7E96533
            EB71B081CA8ABFFFEA0B32B1332890210400E26425009688443F17E97F81F967
            F8D7085BB696CE957E70827E7D97F538D840D7711F64AA844DAF5A0F03641101
            8038D601F00F0982E9B279DDC59979BFB6738BBFE35856FC99B5B4128BACF881
            774200208E450044FAB49CAB5F2F10A99F9999D3AC5656FCFFADB31D2FBCD49F
            45ACF8811E220010A79A0150797FBF145C28131AEEB7BEE36B85B76D2BB2EA44
            56FC99F572E719FA44CE63C50FF40C018038D50800F732FF2512D55D9299F7F7
            9D7081DEEFF6717ACDEDD53FD07A1C6CE005712BFD81B5D3D9AB1FE81D020071
            D20A00F7B2FE5C7DF65D2C3B2DB9215347605BB7C53F5658F167D1F31A8CE74A
            3468BA84C3975B0F03E4190180387D1D004BF5728D48E97C09EB1759DFB9F574
            1EC0A7E32491C86DF1F7B71E071B785457FC5325DAFA2A0987ADB21E06F00101
            80387D15008FE8C2FB6712952F93B0E90DEB3BB59EC97376948E1AB7B57F94B0
            E2CFA2BFE9626A9A48F937FADC69B71E06F009018038C90260DAAC41B2BC6E37
            696E9A9B89C3F4BED5A4B65DA51CB98FF27D4B38646F16DDA34BA7B3383B1F90
            1E02007192054016852D23F569EF76EEE3EC7C99B4E6DC0E8D37594F02F88E00
            401C3F02208C4A22ADDF1029FD5024FAB4F538D880DB09F40629C93499D078A7
            F530405110008893EF00081FE827F2E281BAD2D715BFEC643D0E36E04EC33B43
            6ACA67CAF8D10F5B0F03140D018038F90C80CE7D0F061C2E51F4DFFADDFBADC7
            C1065EE83A4EFF851236BD683D0C50540400E2E42B002A9FE13F469FD6EECC7C
            43ACC7C106FE2E41F013D9BCEECACC9CDB012830020071F2110093DB3E2A1D91
            5BE91F2E1CAE378382BBC59DDB61E7E7AFCED4419F80822300D01DF759FD19FA
            F4B84CC28685D6C3742F0A249CF705BD72A25EFFA2F8FE5CCE1FB7A2FFBD94CA
            E7C884D1B7590F0360437E2F3409801EEADC52BB5806D6FC4F668FAFBE6EC7BE
            1FE8779FB01E071BA81CEDB14657FCECD807641A010077A43EDDDA2FE9D67EFD
            7DD6C36C943B1DEFEAE85089227756BEEDADC7C106BA4EEA54BE88B3F201F940
            0014937B79B6A5F3643CEF1DFC3B396AF86AEB81368AF7F733AEF3C03DE767EE
            A44E00DE1101502CF78844574A5DC7FFC8697B3E6F3D4CAC7547ECFB8AF8FE3C
            CD9FCAE7F74BC13499D070BFF530007AC7EF052B01E03CAB97EB7461FD4B5D58
            DF633D4CACB065B004C1C112C9B1FADD30EB71B081A77589F13389A24BF8FC3E
            907F04809FDC67AC67EABFEE55BAB0BE25F36751EB7C99BF7C983E1DDDA978B7
            B21E076FD7F5327F14DD98F9E712804D4600F8A3ACFF9CB7EBD72BBB4E9D9AAD
            D3EEBE5DE5F8FCA375E6EF092FF36751656FFE52F9029930FA01EB6100F43DBF
            17BAFE07803B4DEA1D1204D7486D30434EAB5F6C3DD03B7247EB0BDABFAB5B93
            FFA5DF7DC87A1C6CE0417D3E5D249BADB8544EDA6B99F53000D24300E4D3225D
            F75F2B35A5AB657CC3DFAD87D92493E67E5ACAA523F5DAC17A19683D0ED6B34A
            DC417B24BA58C2A6D9D6C300A80E02203FF47E44BFD595FEAF74A5FFA0F5309B
            E49C850365E9EA83746EB753DFA7ACC7C1061EEF5CE9F7ABB94C4EAD7FC17A18
            00D5450064DBD3E2CE93EEB6F6C3C6DBF49F2BB21E68934C9EFB31E9703BF405
            DF1576EACB1AB7B5FFBFFA6F738948FD6C0983B2F540006C1000D9F3925E6EEE
            FCBC7ED83827372BFD0B6EEE2FAF6CF6EF12897B997F0FF1FDB9953FEE4C7C97
            49547B85842396580F03C09EDF0BE9FC04C033BAC2FF9D2EA0AF979D96CCCBD5
            11D526B7ED241DE543F4A9E48ED4C72978B3C51DB0E77F2BEFEDE72826015405
            0160E79F52D9F1EA5A91C685B97A29F6470B3697373BF6D5D9DD0E7D7B5A8F83
            0D3CAC317985D40597F3DE3E808D2100AAEB317107E8C9DB7BFA6B4C9AFB3929
            77BEB77F807E37D87A1CACE70D7D5E5DAF5F2F95B06981F53000B28F00485FE5
            237B523343C2FA45D60F498F4DBDF5DDB2A29FAEF0A3A3F5BB5DACC7C1DBE5E0
            14CE00328900E87BEEA5FC3F4910DC2025B941C6373C6EFD30F4D8DAA3F4C977
            F429B29F7E1D603D12D6F378E74EA2958F84E6EFF90520130880BEB15C2F73F5
            E1BC49B7F4674A38F259EBBBDE2B958FEF1DA4F7E3DBFADD0ED6E3603D95F33B
            B0431F803E4200F49EDB896F963E823365CBE57F94B17BAFB4BEBBBD12B66C21
            521AA3D774A51FED2EBE3F27728797F801A4C3EF857DDF06803BD9CE3DFA65A6
            94A29B6442D35F72BB1576D15D75F2DCD2BD252AB92DFD7DF4D2CF7A24AC6791
            04C16F242A5F2D61D313D6C300F01301106FDD4BFB757AC9C3C976E24C9A3B4C
            CAC1C15D47E8DBD67A1CACC7BD6D745DE51322ECC50F207D04C086EE93CE97F6
            CBB3247ACF7C0987ADB2BE1B89840BB693A0637F89A243F4BB5DADC7C17A5E13
            77A09E40AED57F9F5B74C5DF6E3D1080E220002A87DE755BF9B3A5566E91D31B
            9EB21E3B31F7BE7E10EC2B911CA4DFB9BDF96BAC47C25A6E5F915B744BFF6A71
            3BF5854D2BAC0702504C450C800EBDDBF78A94DD694FDDA5D58B2DAFCA99F7BE
            AA2B16B7D2FFB25EFA5B8F84B5DCA19DDBF4B7ED1AE957739D9C32EA15EB8100
            A02801F09C5E6ED57B7B932E80677BB3009E31A346166DF379FD677487E43D50
            2FEFB21E096BB99D466FEF7C79BF369891FBFD470078C7EF0008EFDA4C6A96BE
            5FC68F7ED87A943E5359E98F92CE157EF04DE1043C59E20E02B540025DE147E5
            EB256C7ACE7A2000D818BF03C0179523F3EDAEFF5CFBEB77EE32D47A24BC5570
            B7FE265D2551CDB5B93D081480C22100B2CAADF44B2DA3A4EC56FA9D87E37DAF
            F54858ABF2F2BE94AF13F7D1BDB0E969EB8100A0A708802C614B3FCBDCCEA37F
            AA7C648F2D7D00F94700585BB7239F5BE1BBF7F4B7B31E096BB9E3EFCFE93C10
            54BFE04639B5FE05EB8100A0AF100016DC47F65E5FB5A7449D5BF95FD5CB16D6
            23612DF70991D9FAAB3153A47C83844D6F580F0400692000AA255CB89504ABBF
            AA2BFD7D45A22FEA7F19683D12D67A522A67DABB517C392E0400BC0302204D93
            DB7690B2FCBBAEF4DD017A1AF4BFD45A8F844EEEE37A7FD6CB4D522AFF9F4C18
            FD57EB8100A0DA0880BE54D9737F572907BAC22FEDA32BFD4F098F7156AC3BB1
            93D4CC64273E0045C7CA29A9CE43F0AE1CA10FA57B2F9F9DF8B2E571A91C0172
            A66CB9FC8F3276EF95D6030140561000BDD1F9D27EF4258982AFE856BE3BD90E
            EFE76783AEE0830522E53F484DE9FF647CC383D60301405611009B226C71EFDD
            EFA6977D444A7BEA4AFFD3D62361ADC7C4EDB51FE8251A304BC2DD965A0F0400
            7940006CCC99B3DF23ABEBF6D295BDAEF445BF72A29D8C70EFE52F9420D0157E
            709384F58BAC0702803C2200D6E8FC6CFE8A7A894AEE237A6E853FCC7A24748A
            F4729F5E66E9D3552F5B2F9070D82AEBA10020EF8A1D00E1FC0F8B94DD4BFA6E
            073EFD2A03AC47422777EADC05FAF49CADFF3E3773AC7D00E87BC50A80F0B66D
            2558DDA0DB946E65FF15BD6C6F3D123AB943ECB65656F8A5D9128E7ACC7A2000
            F09DDF0170D6FC2D65657B83DECD26FD6E0FE165FDAC784D2F6D120473252ACF
            91B0F101FD378AAC87028022F12B00C296C1BA5219A55BF8BAC20F468B44BBE8
            7FADB11E0BF2AAB897F403992741799E7CFCC5BB64CC980EEBA100A0C8F21D00
            9593EAEC26915BD9BB957EF459FD5A673D16648974BE87AF5BF912CD1369BC4F
            C2A06C3D1400609D7C05C0B459836459BFCFEBB5913AFA88CA5776DCCB80E7F4
            325F82E036093A16C884A6BFF0923E00645BB60360CAEC21B2BA3452A2923B91
            CE28BDEC2ABCA46FCDBD74BF48B7EC174A50BA5DFF6DE6B3D31E00E44FF60220
            6CF9B848E990AE03F00CCBE48CC5F28A5EFE54B9E84A5F06FE99A3ED0140FE65
            67E51A3ED04FE485697AED18E1B4B956DCFBF40FEA8A5E57F6A5855223B7CBF8
            FA8778391F00FC938D00085B06E828B7E8B546EB510AE619BDDC2941709744FA
            55CABA75DFF4AAF5500080F46524005A2FD63F8FB01EC3732FEAE52E712B7CD1
            157E5D70A79C56BFD87A2800800DFB0098D4FA1929CB1D9998C51FEE403BF774
            AEE8DD0ABF462FE31B1EB71E0A00901DF62BDDB0E5521DE330EB3172CC6DC53F
            209D7BE607774BA9E36E29373DC8E7EE010071321000AD4FE89F1FB41E2307DA
            A573073DB95782E0AF221DF74A34E01E09777FD97A300040FED8064065CFFF15
            E67364CF53FA90B8F3DCDF2F41B44882F27DB2C58ABFC9D8BD575A0F0600F083
            7100B4D4EA08ABAD1F0443AF5456F4D103BA55BF48A2F20322FDEE9370C412EB
            C100007EB3DFF20E5BDDB9DE7D3E2DAFFB0CBD6ED1CB239D97A07385AF2BFBE8
            7E099B5EB41E0E00504C590880DFE89F07598FD107DCD1F1BA56F2E20E9EF388
            6ED13F2CB2F923120E5F6E3D1C00006F9581006869D4315AACC7D844AFEBC51D
            F7FE1F3AF363FAE83DAA5BF3BAA2AF7D58C291CF5A0F0700C0A6B20F00276CBD
            56FFFCA6F5185279B9DEADC82B2BF940BF4681AEECCBFA7DBFC7786F1E00E08B
            8C0440CB165DAF02EC92F22DB91D0EDDE16FDD7BF24F54BE467A293DA9B7AFDF
            77E84ABE6985F5C3010040DAB211004E6704942ED515F27EBDFC09EE34B5CFEB
            5D5AAC3FC3ADE4FFA95F9F94A0F4946ED73F25B5EDFF94F6D18B39400E000059
            0A8035C2B67A91F2913A5A937EB79D540E80A32BF6CE97E69FD3FFFE8C4EAD5F
            A367258A74655FF3ACD4C962F9E8734B64CC980EEBF10100C883EC05C05BB903
            05853BAFE674B40000F4AD6C0700000048050100004001110000001410010000
            4001110000001410010000400111000000141001000040011100000014100100
            0040011100000014100100004001110000001410010000400111000000141001
            0000400111000000141001000040011100000014100100004001110000001410
            0100004001110000001410010000400111000000141001000040011100000014
            1001000040011100000014100100004001110000001410010000400111000000
            1410010000400111000000141001000040011100000014100100004001110000
            0014100100004001110000001410010000400111000000141001000040011100
            0000141001000040011100000014100100004001110000001410010000400111
            0000001410010000400111000000141001000040011100000014100100004001
            1100000014100100004001110000001410010000400111000000141001000040
            0111000000141001000040011100000014100100004001110000001410010000
            400111000000141001000040011100000014D0FF03CCE9654BB12842F8000000
            0049454E44AE426082}
          Proportional = True
          ExplicitWidth = 512
          ExplicitHeight = 512
        end
        object labelMenu: TLabel
          Left = 0
          Top = 310
          Width = 686
          Height = 71
          CustomHint = BalloonHint
          Align = alBottom
          Alignment = taCenter
          Caption = 'Fa'#231'a+ Sistema de Gest'#227'o'
          Font.Charset = ANSI_CHARSET
          Font.Color = 12615680
          Font.Height = -53
          Font.Name = 'Segoe UI Semibold'
          Font.Style = []
          ParentFont = False
          Visible = False
          ExplicitWidth = 603
        end
      end
    end
    object cardBase: TCard
      Left = 0
      Top = 0
      Width = 746
      Height = 441
      CustomHint = BalloonHint
      Caption = 'Base'
      CardIndex = 3
      TabOrder = 3
      object cardpanelBase: TCardPanel
        Left = 0
        Top = 33
        Width = 746
        Height = 408
        CustomHint = BalloonHint
        Align = alClient
        ActiveCard = cardSubMenu
        BevelOuter = bvNone
        Color = clWindow
        Padding.Top = 5
        ParentBackground = False
        TabOrder = 0
        object cardSubMenu: TCard
          Left = 0
          Top = 5
          Width = 746
          Height = 403
          CustomHint = BalloonHint
          Caption = 'SubMenu'
          CardIndex = 0
          ParentBackground = False
          ParentColor = True
          TabOrder = 0
          object menuItem: TCategoryButtons
            AlignWithMargins = True
            Left = 5
            Top = 3
            Width = 200
            Height = 397
            Margins.Left = 5
            CustomHint = BalloonHint
            Align = alLeft
            BevelInner = bvNone
            BevelOuter = bvNone
            BorderStyle = bsNone
            ButtonFlow = cbfVertical
            ButtonHeight = 25
            ButtonWidth = 200
            ButtonOptions = [boFullSize, boShowCaptions]
            Categories = <
              item
                Caption = 'PCP'
                Color = clNone
                Collapsed = False
                Items = <>
                VisibleGutter = False
              end>
            DoubleBuffered = False
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 4143160
            Font.Height = -11
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            HotButtonColor = 16765098
            ParentDoubleBuffered = False
            RegularButtonColor = clWindow
            SelectedButtonColor = clWindow
            TabOrder = 0
            StyleName = 'Windows'
          end
          object panelcatrelSubMenu: TPanel
            AlignWithMargins = True
            Left = 208
            Top = 5
            Width = 200
            Height = 398
            Margins.Left = 0
            Margins.Top = 5
            Margins.Right = 0
            Margins.Bottom = 0
            CustomHint = BalloonHint
            Align = alLeft
            BevelKind = bkFlat
            BevelOuter = bvNone
            Color = 16772574
            ParentBackground = False
            TabOrder = 1
            Visible = False
            object labelSubMenuRelat: TLabel
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 190
              Height = 15
              CustomHint = BalloonHint
              Align = alTop
              Caption = 'Relat'#243'rios:'
              Color = 14737882
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 5131854
              Font.Height = -12
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              ParentColor = False
              ParentFont = False
              ExplicitWidth = 55
            end
            object menuSubMenuRelat: TCategoryButtons
              Left = 0
              Top = 21
              Width = 196
              Height = 373
              Margins.Left = 5
              CustomHint = BalloonHint
              Align = alClient
              BorderStyle = bsNone
              ButtonFlow = cbfVertical
              ButtonHeight = 35
              ButtonWidth = 200
              ButtonOptions = [boFullSize, boShowCaptions]
              Categories = <>
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 4143160
              Font.Height = -11
              Font.Name = 'Segoe UI Semibold'
              Font.Style = []
              HotButtonColor = 16765098
              Images = imagelistMenu
              RegularButtonColor = 16772317
              SelectedButtonColor = 16772317
              TabOrder = 0
              Visible = False
            end
          end
        end
      end
      object panelmenuSubMenu: TPanel
        Left = 0
        Top = 0
        Width = 746
        Height = 33
        CustomHint = BalloonHint
        Align = alTop
        BevelOuter = bvNone
        Color = clWindow
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindow
        Font.Height = -12
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentBackground = False
        ParentFont = False
        TabOrder = 1
        object lineSubMenu: TPanel
          Left = 0
          Top = 32
          Width = 746
          Height = 1
          CustomHint = BalloonHint
          Align = alBottom
          Color = 8163695
          ParentBackground = False
          TabOrder = 1
        end
        object menuSubMenu: TCategoryButtons
          AlignWithMargins = True
          Left = 1
          Top = 0
          Width = 745
          Height = 32
          Margins.Left = 1
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          CustomHint = BalloonHint
          Align = alClient
          BevelOuter = bvNone
          BorderStyle = bsNone
          ButtonFlow = cbfHorizontal
          ButtonHeight = 25
          ButtonWidth = 125
          ButtonOptions = [boGradientFill, boShowCaptions]
          Categories = <
            item
              Color = 16053492
              Collapsed = False
              Items = <
                item
                  Caption = '1.SubMenu'
                end>
              VisibleGutter = False
            end>
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          HotButtonColor = 16765098
          RegularButtonColor = 16772317
          SelectedButtonColor = 16765098
          TabOrder = 0
          OnButtonClicked = menuSubMenuButtonClicked
        end
      end
    end
  end
  object actionMenu: TActionList
    Images = imagelistMenu
    Left = 618
    Top = 44
    object actMenu: TAction
      Caption = 'actMenu'
      OnExecute = actMenuExecute
    end
    object act01Cadastro: TAction
      Caption = '    1.Arquivo'
      ImageIndex = 5
      OnExecute = actMenuExecute
    end
    object act02Administrativo: TAction
      Caption = '    2.Administrativo'
      ImageIndex = 0
      Visible = False
      OnExecute = actMenuExecute
    end
    object act03Financeiro: TAction
      Caption = '    3.Financeiro'
      OnExecute = actMenuExecute
    end
    object act04Comercial: TAction
      Caption = '    4.Comercial'
      ImageIndex = 4
      OnExecute = actMenuExecute
    end
    object act05Estoque: TAction
      Caption = '    5.Estoque'
      ImageIndex = 2
      OnExecute = actMenuExecute
    end
    object act06Fabrica: TAction
      Caption = '    6.Fabrica'
      ImageIndex = 3
      OnExecute = actMenuExecute
    end
    object act99Configuracoes: TAction
      Caption = '    9.Configura'#231#245'es'
      ImageIndex = 1
      OnExecute = actMenuExecute
    end
  end
  object imagelistMenu: TImageList
    ColorDepth = cd32Bit
    Height = 24
    Width = 24
    Left = 618
    Top = 95
    Bitmap = {
      494C010106001400040018001800FFFFFFFF2110FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000600000003000000001002000000000000048
      0000000000000000000000000000000000000000000000000000000000002727
      2727313131310606060600000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000060606063131
      313127272727000000000000000000000000ACACACACBCBCBCBCBBBBBBBBBBBB
      BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB
      BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB
      BBBBBBBBBBBBBBBBBBBBBCBCBCBCABABABAB0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001F1F1F1FBCBCBCBC9F9F
      9F9F92929292C6C6C6C643434343000000000000000000000000000000001414
      1414141414140000000000000000000000000000000043434343C7C7C7C79292
      92929F9F9F9FBCBCBCBC1E1E1E1E00000000C0C0C0C000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000C0C0C0C00000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BFBFBFBFC6C6C6C61313
      131306060606A5A5A5A5D6D6D6D61818181868686868BDBDBDBDC0C0C0C0AEAE
      AEAEAEAEAEAEC0C0C0C0BDBDBDBD6868686818181818D6D6D6D6A3A3A3A30606
      060614141414C7C7C7C7BEBEBEBE00000000BFBFBFBF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000BFBFBFBF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000292929299D9D9D9D4F4F4F4FF3F3
      F3F3E5E5E5E58F8F8F8F5E5E5E5E686868682E2E2E2E0B0B0B0B000000000000
      000000000000000000000B0B0B0B2E2E2E2E696969695D5D5D5D8F8F8F8FE5E5
      E5E5F3F3F3F34F4F4F4F9E9E9E9E28282828BFBFBFBF00000000000000000000
      00000000000000000000000000000D0D0D0D4141414144444444444444444444
      4444444444444444444444444444414141410D0D0D0D00000000000000000000
      0000000000000000000000000000BFBFBFBF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000002C2C2C2C93939393545454547A7A
      7A7A3B3B3B3B93939393545454546B6B6B6B0000000000000000000000000000
      0000000000000000000000000000000000006C6C6C6C53535353949494943A3A
      3A3A7A7A7A7A53535353949494942B2B2B2BBFBFBFBF00000000000000000000
      0000000000000000000000000000B7B7B7B77D7D7D7D77777777777777777777
      77777777777777777777777777777D7D7D7DB6B6B6B600000000000000000000
      0000000000000000000000000000BFBFBFBF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000004040404C5C5C5C521212121C1C1
      C1C1CDCDCDCD38383838AFAFAFAF2929292900000000000000009B9B9B9BBBBB
      BBBBBBBBBBBB9B9B9B9B00000000000000002A2A2A2AADADADAD39393939CDCD
      CDCDC1C1C1C121212121C6C6C6C603030303BFBFBFBF00000000000000000000
      000000000000000000000000000095959595BEBEBEBEBBBBBBBBBBBBBBBBBBBB
      BBBBBBBBBBBBBBBBBBBBBBBBBBBBBEBEBEBE9393939300000000000000000000
      0000000000000000000000000000BFBFBFBF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000003F3F3F3FC2C2C2C26060
      606054545454AFAFAFAF6F6F6F6F080808080000000000000000BFBFBFBF0000
      000000000000BFBFBFBF00000000000000000808080870707070ADADADAD5353
      535360606060C2C2C2C23E3E3E3E00000000BFBFBFBF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000BFBFBFBF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000181818186060
      60606A6A6A6A2A2A2A2A03030303BDBDBDBD5050505000000000BFBFBFBF0000
      000000000000BFBFBFBF0000000050505050BDBDBDBD030303032B2B2B2B6A6A
      6A6A60606060171717170000000000000000BFBFBFBF00000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000BFBFBFBF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000686868682D2D
      2D2D0000000000000000000000000B0B0B0B4646464600000000BFBFBFBF0000
      000000000000BFBFBFBF00000000464646460B0B0B0B00000000000000000000
      00002E2E2E2E696969690000000000000000C8C8C8C801010101000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000001010101C9C9C9C90000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000BDBDBDBD0B0B
      0B0B000000000000000000000000000000000000000000000000BFBFBFBF0000
      000000000000BFBFBFBF00000000000000000000000000000000000000000000
      00000B0B0B0BBCBCBCBC0000000000000000ECECECECBBBBBBBBBBBBBBBBBBBB
      BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB
      BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB333333339191
      91916161616162626262BBBBBBBBECECECEC0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000001010101C0C0C0C00000
      0000000000000000000000000000000000000000000048484848BFBFBFBF0000
      000000000000BFBFBFBF48484848000000000000000000000000000000000000
      000000000000BFBFBFBF0101010100000000D8D8D8D888888888888888888888
      8888888888888888888888888888888888888888888888888888888888888888
      8888888888888888888888888888888888888888888888888888888888888888
      8888888888888888888888888888D8D8D8D80000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000014141414ACACACAC0000
      00000000000000000000000000000000000000000000D2D2D2D20F0F0F0F0000
      0000000000000F0F0F0FD2D2D2D2000000000000000000000000000000000000
      000000000000ACACACAC1313131300000000B6B6B6B653535353444444444444
      4444444444444444444444444444444444444444444444444444444444444444
      4444444444444444444444444444444444444444444444444444444444444444
      4444444444444444444453535353B6B6B6B60000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000014141414ABABABAB0000
      00000000000000000000000000000000000000000000BFBFBFBF000000000000
      00000000000000000000BFBFBFBF000000000000000000000000000000000000
      000000000000ACACACAC13131313000000008080808045454545000000003636
      36367474747433333333BBBBBBBBBBBBBBBBBBBBBBBB79797979000000000000
      00000000000091919191BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB333333337474
      74743636363600000000464646467F7F7F7F0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000001010101BFBFBFBF0000
      00000000000000000000000000000000000000000000BFBFBFBF000000000000
      00000000000000000000BFBFBFBF000000000000000000000000000000000000
      000000000000BFBFBFBF0101010100000000474747477D7D7D7D000000004040
      4040808080802424242488888888888888888888888888888888888888888888
      8888242424240000000000000000151515158686868688888888242424248080
      808040404040000000007E7E7E7E464646460000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000BDBDBDBD0A0A
      0A0A0000000000000000000000000000000000000000C3C3C3C31F1F1F1F0000
      00000000000020202020C2C2C2C2000000000000000000000000000000000000
      00000B0B0B0BBCBCBCBC000000000000000010101010B3B3B3B3000000004040
      4040808080800F0F0F0F44444444444444444444444444444444444444444444
      44440E0E0E0E00000000000000000707070743434343444444440E0E0E0E8080
      80804040404000000000B4B4B4B4111111110000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000686868682D2D
      2D2D0000000000000000000000000B0B0B0B464646462E2E2E2ED0D0D0D0E4E4
      E4E4E4E4E4E4D0D0D0D02D2D2D2D464646460B0B0B0B00000000000000000000
      00002D2D2D2D68686868000000000000000000000000C3C3C3C3010101014040
      40408080808033333333797979794B4B4B4BBBBBBBBBBBBBBBBBBABABABA1C1C
      1C1C000000000000000000000000000000000000000000000000000000008080
      80804040404001010101C1C1C1C1000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000161616166767
      6767707070702A2A2A2A03030303BDBDBDBD5050505000000000BDBDBDBD0D0D
      0D0D0E0E0E0EBEBEBEBE0000000050505050BDBDBDBD030303032B2B2B2B7070
      707067676767161616160000000000000000000000009D9D9D9D272727274040
      4040808080802424242457575757353535358888888888888888888888888888
      8888888888883535353500000000000000000000000000000000000000008080
      808040404040272727279D9D9D9D000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000043434343D2D2D2D25F5F
      5F5F51515151BDBDBDBD76767676080808080000000000000000B1B1B1B13030
      303031313131B0B0B0B000000000000000000808080877777777BDBDBDBD5151
      51515F5F5F5FD2D2D2D24242424200000000000000003D3D3D3DB2B2B2B24040
      4040808080800F0F0F0F28282828171717174444444444444444444444444444
      4444444444441717171700000000000000000000000000000000000000008080
      808040404040B2B2B2B23C3C3C3C000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000005050505C9C9C9C9C2C2C2C25454
      545449494949C1C1C1C1C1C1C1C12D2D2D2D00000000000000001E1E1E1EA2A2
      A2A2A1A1A1A11D1D1D1D00000000000000002D2D2D2DC1C1C1C1C0C0C0C04848
      484855555555C3C3C3C3C9C9C9C9050505050000000000000000000000003C3C
      3C3CA2A2A2A24444444444444444444444444444444444444444444444444444
      444444444444444444444444444444444444444444444444444444444444A2A2
      A2A23C3C3C3C0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000333333338F8F8F8F3C3C3C3CD5D5
      D5D5B8B8B8B87B7B7B7B50505050727272720000000000000000000000000000
      00000000000000000000000000000000000073737373505050507C7C7C7CB8B8
      B8B8D6D6D6D63B3B3B3B90909090333333330000000000000000000000000606
      0606B2B2B2B29999999977777777777777777777777777777777777777777777
      777777777777777777777777777777777777777777777777777799999999B2B2
      B2B2060606060000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000020202020A0A0A0A04F4F4F4F8C8C
      8C8C4E4E4E4E8E8E8E8E616161615F5F5F5F2D2D2D2D0A0A0A0A000000000000
      000000000000000000000A0A0A0A2E2E2E2E60606060606060608E8E8E8E4D4D
      4D4D8C8C8C8C4E4E4E4EA1A1A1A11F1F1F1F0000000000000000000000000000
      000059595959C9C9C9C9BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB
      BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBC9C9C9C95858
      5858000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000BABABABA313131318E8E
      8E8EA7A7A7A729292929C2C2C2C21616161668686868BEBEBEBEC0C0C0C0AEAE
      AEAEAEAEAEAEC0C0C0C0BDBDBDBD6969696917171717C1C1C1C129292929A7A7
      A7A78E8E8E8E32323232B9B9B9B9000000000000000000000000000000000000
      000000000000BCBCBCBC44444444444444444444444444444444444444444444
      4444444444444444444444444444444444444444444444444444BCBCBCBC0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000001D1D1D1DBABABABA9F9F
      9F9F95959595C5C5C5C53E3E3E3E000000000000000000000000000000001515
      151515151515000000000000000000000000000000003F3F3F3FC5C5C5C59595
      9595A0A0A0A0BABABABA1D1D1D1D000000000000000000000000000000000000
      00000000000039393939DDDDDDDD777777777777777777777777777777777777
      77777777777777777777777777777777777777777777DDDDDDDD383838380000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000002020
      20202C2C2C2C0404040400000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000040404042C2C
      2C2C202020200000000000000000000000000000000000000000000000000000
      00000000000000000000C4C4C4C4BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBB
      BBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBBC4C4C4C4000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000CECECECEF0F0F0F0FCFCFCFCEEEE
      EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF8F8F8F8F4F4F4F4F2F2F2F2FAFA
      FAFAEEEEEEEEFDFDFDFDEFEFEFEFEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF3F3
      F3F3F9F9F9F9EEEEEEEE56565656000000000000000000000000000000000000
      000000000000000000000000000000000000000000000606060688888888E5E5
      E5E5E5E5E5E58888888806060606000000000000000000000000000000000000
      000000000000000000000000000000000000E9E9E9E9CCCCCCCCC0C0C0C00000
      0000000000000000000000000000000000000000000000000000E9E9E9E9CCCC
      CCCCCCCCCCCCCCCCCCCCDDDDDDDDF5F5F5F5CCCCCCCCCCCCCCCCCCCCCCCCE0E0
      E0E05A5A5A5AC0C0C0C0CCCCCCCCE9E9E9E90000000031313131949494948D8D
      8D8D888888888888888888888888888888888888888888888888888888888888
      8888888888888888888888888888888888888888888888888888888888888888
      88888D8D8D8D9494949431313131000000000000000020202020CFCFCFCF0000
      0000000000000000000000000000000000008F8F8F8F6060606038383838B7B7
      B7B700000000DFDFDFDF10101010000000000000000000000000000000005050
      50509F9F9F9F0000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000088888888FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF87878787000000000000000000000000000000000000
      000000000000000000000000000000000000CCCCCCCC00000000CCCCCCCC0000
      0000000000000000000000000000000000000000000000000000CCCCCCCC0000
      000000000000000000005C5C5C5CD6D6D6D60000000000000000000000006666
      666666666666CCCCCCCC00000000CCCCCCCC363636368A8A8A8A040404040000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000050505058B8B8B8B353535350000000020202020CFCFCFCF0000
      0000000000000000000000000000000000008F8F8F8F6060606030303030AFAF
      AFAF00000000DFDFDFDF10101010000000000000000000000000000000005050
      50509F9F9F9F0000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E5E5E5E5FFFFFFFF3C3C
      3C3C3D3D3D3DFFFFFFFFE5E5E5E5000000000000000000000000000000000000
      000000000000000000000000000000000000CCCCCCCC00000000CCCCCCCC0000
      0000000000000000000000000000000000000000000000000000CCCCCCCC0000
      000000000000000000005C5C5C5CD6D6D6D60000000000000000000000006666
      666666666666CCCCCCCC00000000CCCCCCCC9797979703030303060606069090
      909096969696414141411111111196969696989898982E2E2E2E1F1F1F1F9898
      9898989898981E1E1E1E2F2F2F2F989898989696969610101010424242429595
      9595909090900606060604040404969696960000000020202020CFCFCFCF2C2C
      2C2CEAEAEAEAEEEEEEEEEEEEEEEE636363638F8F8F8F60606060000000000505
      050500000000DFDFDFDF10101010DADADADAEEEEEEEEEEEEEEEE9F9F9F9F5050
      50509F9F9F9F0000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000042424242FFFFFFFFFFFFFFFF0000
      000000000000FFFFFFFFFFFFFFFF414141410000000000000000000000000000
      000000000000000000000000000000000000CCCCCCCC00000000CCCCCCCC0000
      0000000000000000000000000000000000000000000000000000CCCCCCCC4646
      4646CCCCCCCCC0C0C0C05C5C5C5CD6D6D6D66F6F6F6FCCCCCCCC979797976666
      666666666666CCCCCCCC00000000CCCCCCCC9090909000000000484848484B4B
      4B4B0000000093939393666666662D2D2D2D0404040490909090838383831111
      1111111111118282828290909090040404042E2E2E2E65656565949494940000
      00004C4C4C4C4848484800000000909090900000000020202020CFCFCFCF4040
      4040AFAFAFAF0000000070707070808080808F8F8F8F606060601B1B1B1B8383
      838300000000DFDFDFDF10101010EFEFEFEF0000000030303030BFBFBFBF5050
      50509F9F9F9F0000000000000000000000000000000000000000090909095C5C
      5C5C707070702A2A2A2A24242424C3C3C3C3FFFFFFFFFFFFFFFFE4E4E4E40000
      000000000000E5E5E5E5FFFFFFFFFFFFFFFFC1C1C1C122222222292929297070
      70705A5A5A5A090909090000000000000000CCCCCCCC00000000CCCCCCCC0000
      0000000000000000000000000000000000000000000000000000D6D6D6D68585
      858585858585D6D6D6D67E7E7E7EE5E5E5E5BDBDBDBD7D7D7D7DDEDEDEDE9D9D
      9D9D6C6C6C6CCCCCCCCC00000000CCCCCCCC91919191000000001B1B1B1B9E9E
      9E9E6C6C6C6C757575752F2F2F2F95959595787878785F5F5F5F474747478787
      878787878787464646466060606077777777959595952E2E2E2E767676766B6B
      6B6B9F9F9F9F1A1A1A1A00000000919191910000000020202020CFCFCFCF4040
      4040B5B5B5B51111111179797979808080808F8F8F8F6A6A6A6A111111111111
      111111111111E1E1E1E110101010F0F0F0F0111111113E3E3E3EBFBFBFBF5050
      50509F9F9F9F0000000000000000000000000000000017171717DBDBDBDBFFFF
      FFFFFFFFFFFFFEFEFEFEF7F7F7F7FFFFFFFFE9E9E9E9878787871B1B1B1B0000
      0000000000001B1B1B1B88888888EAEAEAEAFFFFFFFFF6F6F6F6FEFEFEFEFFFF
      FFFFFFFFFFFFDADADADA1616161600000000CCCCCCCC00000000CCCCCCCC0000
      00000000000000000000000000000000000000000000000000008E8E8E8EA1A1
      A1A1A1A1A1A1A9A9A9A9B3B3B3B3F4F4F4F4DBDBDBDBD8D8D8D8DDDDDDDDE7E7
      E7E781818181CCCCCCCC00000000CCCCCCCC6B6B6B6B42424242000000001212
      12122A2A2A2A0000000000000000181818182424242400000000000000001E1E
      1E1E1E1E1E1E0000000000000000242424241717171700000000000000002A2A
      2A2A121212120000000044444444696969690000000020202020CFCFCFCF2828
      2828D9D9D9D9DDDDDDDDDDDDDDDD5B5B5B5B69696969DDDDDDDDDDDDDDDDDDDD
      DDDDDDDDDDDDD0D0D0D007070707CACACACADDDDDDDDDDDDDDDD929292925050
      50509F9F9F9F0000000000000000000000000000000090909090FFFFFFFFCFCF
      CFCF9B9B9B9BF7F7F7F7FFFFFFFFB5B5B5B51111111100000000000000000000
      000000000000000000000000000012121212B5B5B5B5FFFFFFFFF6F6F6F69999
      9999CECECECEFFFFFFFF8F8F8F8F00000000CCCCCCCC00000000CCCCCCCC0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000033333333999999990000000000000000000000006666
      666666666666CCCCCCCC00000000CCCCCCCC010101017C7C7C7C8A8A8A8A5252
      525271717171767676767676767676767676757575755C5C5C5C767676767676
      767676767676767676765C5C5C5C757575757676767676767676767676767171
      7171525252528B8B8B8B7B7B7B7B010101010000000020202020CFCFCFCF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005050
      50509F9F9F9F00000000000000000000000000000000BFBFBFBFFFFFFFFF4444
      4444000000001F1F1F1F4B4B4B4B020202020000000000000000000000000000
      000000000000000000000000000000000000020202024B4B4B4B1D1D1D1D0000
      000044444444FFFFFFFFBDBDBDBD00000000CCCCCCCC00000000CCCCCCCC0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000033333333999999990000000000000000000000006666
      666666666666CCCCCCCC00000000CCCCCCCC00000000000000000E0E0E0E3B3B
      3B3BC1C1C1C1767676767676767676767676BCBCBCBCA8A8A8A87D7D7D7D7676
      7676767676767D7D7D7DA8A8A8A8BCBCBCBC767676767676767676767676C1C1
      C1C13B3B3B3B0E0E0E0E00000000000000000000000020202020CFCFCFCF0606
      060642424242444444444444444415151515000000001D1D1D1D444444444444
      44443F3F3F3F0101010100000000373737374444444444444444262626265050
      50509F9F9F9F0000000000000000000000000000000092929292FFFFFFFFCBCB
      CBCB2F2F2F2F000000000000000000000000000000001D1D1D1DAAAAAAAAF1F1
      F1F1F1F1F1F1A9A9A9A91C1C1C1C000000000000000000000000000000002F2F
      2F2FCBCBCBCBFFFFFFFF9191919100000000CCCCCCCC00000000CCCCCCCC0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000033333333999999998D8D8D8DD6D6D6D6C0C0C0C06666
      666666666666CCCCCCCC00000000CCCCCCCC0000000000000000000000000000
      00008F8F8F8F00000000000000000000000081818181888888880E0E0E0E0000
      0000000000000E0E0E0E88888888818181810000000000000000000000008F8F
      8F8F000000000000000000000000000000000000000020202020CFCFCFCF3E3E
      3E3EE4E4E4E4AAAAAAAACFCFCFCF7E7E7E7E000000009E9E9E9EC5C5C5C5AAAA
      AAAAEFEFEFEF1E1E1E1E00000000F8F8F8F8AAAAAAAABABABABABDBDBDBD5050
      50509F9F9F9F000000000000000000000000000000001A1A1A1AD8D8D8D8FFFF
      FFFFF9F9F9F925252525000000000000000027272727EEEEEEEEFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFECECECEC1C1C1C1C000000000000000026262626F9F9
      F9F9FFFFFFFFD8D8D8D81919191900000000CCCCCCCC00000000CCCCCCCC0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000033333333C2C2C2C2C2C2C2C285858585E0E0E0E0A3A3
      A3A366666666CCCCCCCC00000000CCCCCCCC0000000000000000000000000000
      00008F8F8F8F12121212444444441919191981818181888888880E0E0E0E3737
      3737373737370E0E0E0E88888888818181811919191944444444121212128F8F
      8F8F000000000000000000000000000000000000000020202020CFCFCFCF4040
      4040AFAFAFAF000000007070707080808080000000009F9F9F9F505050500000
      0000CFCFCFCF2020202000000000EFEFEFEF0000000030303030BFBFBFBF5050
      50509F9F9F9F00000000000000000000000000000000000000000F0F0F0FEAEA
      EAEAFFFFFFFF343434340000000000000000AFAFAFAFFFFFFFFFB6B6B6B61C1C
      1C1C1D1D1D1DB7B7B7B7FFFFFFFFA9A9A9A9000000000000000033333333FFFF
      FFFFEAEAEAEA101010100000000000000000CCCCCCCC00000000CCCCCCCC0000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000A0A0A0A646464646666666666666666666666666666
      66661D1D1D1DCCCCCCCC00000000CCCCCCCC0000000000000000000000000000
      0000A1A1A1A177777777A8A8A8A88B8B8B8B9C9C9C9C7C7C7C7C3B3B3B3BC4C4
      C4C4C4C4C4C43C3C3C3C7B7B7B7B9C9C9C9C8B8B8B8BA8A8A8A877777777A1A1
      A1A1000000000000000000000000000000000000000020202020CFCFCFCF4040
      4040D5D5D5D577777777B3B3B3B380808080000000009F9F9F9FA2A2A2A27777
      7777E6E6E6E62020202000000000F7F7F7F77777777791919191BFBFBFBF5050
      50509F9F9F9F000000000000000000000000000000000000000000000000F4F4
      F4F4FFFFFFFF111111110000000000000000F2F2F2F2FFFFFFFF1C1C1C1C0000
      0000000000001D1D1D1DFFFFFFFFF0F0F0F0000000000000000012121212FFFF
      FFFFF3F3F3F3000000000000000000000000CCCCCCCC00000000E5E5E5E5CCCC
      CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC
      CCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCCC
      CCCCCCCCCCCCE5E5E5E500000000CCCCCCCC0000000000000000000000000000
      0000393939397B7B7B7BA3A3A3A381818181424242420E0E0E0E636363639D9D
      9D9D9D9D9D9D636363630D0D0D0D4343434381818181A3A3A3A37B7B7B7B3939
      3939000000000000000000000000000000000000000020202020CFCFCFCF1010
      10107575757577777777777777772B2B2B2B000000003A3A3A3A777777777777
      7777717171710505050500000000676767677777777777777777494949495050
      50509F9F9F9F000000000000000000000000000000000000000000000000F4F4
      F4F4FFFFFFFF111111110000000000000000F2F2F2F2FFFFFFFF1C1C1C1C0000
      0000000000001D1D1D1DFFFFFFFFF1F1F1F1000000000000000010101010FFFF
      FFFFF4F4F4F4000000000000000000000000CCCCCCCC00000000D2D2D2D23333
      3333333333333333333333333333333333333333333333333333333333333333
      3333333333333333333333333333333333333333333333333333333333333333
      333333333333D2D2D2D200000000CCCCCCCC0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000020202020CFCFCFCF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005050
      50509F9F9F9F000000000000000000000000000000000000000010101010EAEA
      EAEAFFFFFFFF333333330000000000000000ACACACACFFFFFFFFB4B4B4B41B1B
      1B1B1C1C1C1CB6B6B6B6FFFFFFFFAAAAAAAA000000000000000033333333FFFF
      FFFFEAEAEAEA0F0F0F0F0000000000000000CCCCCCCC00000000DEDEDEDE9999
      9999999999999999999999999999999999999999999999999999999999999999
      9999999999999999999999999999999999999999999999999999999999999999
      999999999999DEDEDEDE00000000CCCCCCCC0000000000000000000000000000
      000000000000000000000000000000000000000000002E2E2E2E000000000000
      000000000000000000002E2E2E2E000000000000000000000000000000000000
      0000000000000000000000000000000000000000000020202020CFCFCFCF1C1C
      1C1CA7A7A7A7AAAAAAAAAAAAAAAA434343430000000059595959AAAAAAAAAAAA
      AAAAA3A3A3A30B0B0B0B0000000098989898AAAAAAAAAAAAAAAA6E6E6E6E5050
      50509F9F9F9F000000000000000000000000000000001A1A1A1AD8D8D8D8FFFF
      FFFFF9F9F9F92525252500000000000000001D1D1D1DEDEDEDEDFFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFFEEEEEEEE1D1D1D1D000000000000000026262626F9F9
      F9F9FFFFFFFFD7D7D7D71818181800000000CCCCCCCC00000000E9E9E9E99999
      9999999999999999999999999999999999999999999999999999999999999999
      9999999999999999999999999999999999999999999999999999999999999999
      999999999999E8E8E8E800000000CCCCCCCC0000000000000000000000000000
      000000000000000000000000000000000000000000008F8F8F8F000000000000
      000000000000000000008F8F8F8F000000000000000000000000000000000000
      0000000000000000000000000000000000000000000020202020CFCFCFCF4040
      4040C5C5C5C5444444449696969680808080000000009F9F9F9F7E7E7E7E4444
      4444DCDCDCDC2020202000000000F3F3F3F34444444467676767BFBFBFBF5050
      50509F9F9F9F0000000000000000000000000000000092929292FFFFFFFFCACA
      CACA2F2F2F2F000000000000000000000000000000001D1D1D1DACACACACF2F2
      F2F2F2F2F2F2AFAFAFAF27272727000000000000000000000000000000002F2F
      2F2FCBCBCBCBFFFFFFFF9090909000000000CCCCCCCC000000002A2A2A2A3333
      3333333333333333333333333333333333333333333333333333333333333333
      3333333333333333333333333333333333333333333333333333333333333333
      3333333333332929292900000000CCCCCCCC0000000000000000000000000000
      00000000000000000000000000000000000000000000A3A3A3A3070707070000
      00000000000007070707A3A3A3A3000000000000000000000000000000000000
      0000000000000000000000000000000000000000000020202020CFCFCFCF4040
      4040AFAFAFAF000000007070707080808080000000009F9F9F9F505050500000
      0000CFCFCFCF2020202000000000EFEFEFEF0000000030303030BFBFBFBF5050
      50509F9F9F9F00000000000000000000000000000000BFBFBFBFFFFFFFFF4242
      4242000000001D1D1D1D4A4A4A4A020202020000000000000000000000000000
      000000000000000000000000000000000000020202024A4A4A4A1E1E1E1E0000
      000045454545FFFFFFFFBDBDBDBD00000000CCCCCCCC00000000000000000000
      000000000000000000000000000000000000000000005A5A5A5AE0E0E0E0CCCC
      CCCCCCCCCCCCE0E0E0E059595959000000000000000000000000000000000000
      0000000000000000000015151515DCDCDCDC0000000000000000000000000000
      00000000000000000000000000000000000000000000323232329F9F9F9F4F4F
      4F4F4F4F4F4F9F9F9F9F32323232000000000000000000000000000000000000
      0000000000000000000000000000000000000000000020202020CFCFCFCF3838
      3838F4F4F4F4DDDDDDDDECECECEC787878780000000098989898E8E8E8E8DDDD
      DDDDF8F8F8F81919191900000000F5F5F5F5DDDDDDDDE3E3E3E3B7B7B7B75050
      50509F9F9F9F0000000000000000000000000000000090909090FFFFFFFFCCCC
      CCCC99999999F6F6F6F6FFFFFFFFB5B5B5B51111111100000000000000000000
      000000000000000000000000000012121212B5B5B5B5FFFFFFFFF7F7F7F79A9A
      9A9ACFCFCFCFFFFFFFFF8F8F8F8F00000000AEAEAEAEA6A6A6A6202020200000
      0000000000000000000000000000000000000000000066666666A3A3A3A36666
      666666666666A3A3A3A366666666000000000000000000000000000000000000
      0000040404046F6F6F6FCECECECE4F4F4F4F0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000010101017878
      7878787878780101010100000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000020202020CFCFCFCF0000
      0000101010101111111111111111030303030000000005050505111111111111
      11110E0E0E0E00000000000000000C0C0C0C1111111111111111070707075050
      50509F9F9F9F0000000000000000000000000000000017171717DCDCDCDCFFFF
      FFFFFFFFFFFFFEFEFEFEF6F6F6F6FFFFFFFFE9E9E9E9878787871C1C1C1C0000
      0000000000001B1B1B1B87878787EAEAEAEAFFFFFFFFF7F7F7F7FEFEFEFEFFFF
      FFFFFFFFFFFFDCDCDCDC17171717000000000000000043434343C8C8C8C89999
      999915151515000000000000000000000000000000001D1D1D1D666666666666
      666666666666666666661D1D1D1D000000000000000000000000000000004040
      4040C8C8C8C8888888880C0C0C0C000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000004848
      4848484848480000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000020202020CFCFCFCF0000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000005050
      50509F9F9F9F00000000000000000000000000000000000000000A0A0A0A5D5D
      5D5D717171712A2A2A2A23232323C4C4C4C4FFFFFFFFFFFFFFFFE4E4E4E40000
      000000000000E4E4E4E4FFFFFFFFFFFFFFFFC4C4C4C4232323232A2A2A2A7171
      71715D5D5D5D0A0A0A0A00000000000000000000000000000000010101015555
      5555CDCDCDCD7777777708080808000000000000000000000000000000000000
      000000000000000000000000000000000000000000001C1C1C1CA2A2A2A2B2B2
      B2B2202020200000000000000000000000000000000065656565999999999999
      999999999999999999999999999999999999999999999999999999999999ABAB
      ABABABABABAB9999999999999999999999999999999999999999999999999999
      9999999999999999999964646464000000000000000013131313E5E5E5E5EEEE
      EEEEF3F3F3F3F9F9F9F9EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
      EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF0F0F0F0FCFCFCFCEEEEEEEEEEEE
      EEEE818181810000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000042424242FFFFFFFFFFFFFFFF0000
      000000000000FFFFFFFFFFFFFFFF424242420000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000060606066F6F6F6FD2D2D2D25E5E5E5E0101010100000000000000000000
      00000000000000000000000000000909090977777777CCCCCCCC474747470000
      000000000000000000000000000000000000000000008F8F8F8F000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000008F8F8F8F000000000000000000000000000000000000
      0000505050509F9F9F9F00000000000000000000000000000000000000000000
      00000000000000000000000000000000000020202020CFCFCFCF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000E5E5E5E5FFFFFFFF3A3A
      3A3A3C3C3C3CFFFFFFFFE5E5E5E5000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000001212121288888888C3C3C3C33F3F3F3F000000000000
      000000000000000000004D4D4D4DCECECECE7777777706060606000000000000
      000000000000000000000000000000000000000000008F8F8F8F000000007B7B
      7B7B888888888888888888888888888888888888888888888888888888888888
      8888888888888888888888888888888888888888888888888888888888888888
      88887B7B7B7B000000008F8F8F8F000000000000000000000000000000000000
      0000505050509F9F9F9F00000000000000000000000000000000000000000000
      00000000000000000000000000000000000020202020CFCFCFCF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000088888888FFFFFFFFFFFF
      FFFFFFFFFFFFFFFFFFFF88888888000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000025252525AAAAAAAABABABABA2C2C
      2C2C27272727B6B6B6B6A2A2A2A2161616160000000000000000000000000000
      000000000000000000000000000000000000000000008F8F8F8F000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000008F8F8F8F000000000000000000000000000000000000
      000041414141F7F7F7F7EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
      EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEF0F0F0F0BFBFBFBF000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000606060689898989E6E6
      E6E6E5E5E5E58888888806060606000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      00000000000000000000000000000000000000000000000000003A3A3A3ABFBF
      BFBFBDBDBDBD3232323200000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000073737373888888888888
      8888888888888888888888888888888888888888888888888888888888888888
      8888888888888888888888888888888888888888888888888888888888888888
      888888888888888888887373737300000000424D3E000000000000003E000000
      2800000060000000300000000100010000000000400200000000000000000000
      000000000000000000000000FFFFFF00E3FFC700000000000000000081E78100
      0000000000000000800001000000000000000000003C00000000000000000000
      00FF0000000000000000000000C30000000000000000000080DB010000000000
      00000000C05A03000000000000000000CE5A73000000000000000000CFDBF300
      00000000000000009F99F90000000000000000009F99F9000000000000000000
      9FBDF90000000000000000009FBDF9000000000000000000CF99F30000000000
      00000000CE0073000000000000000000C0420300000000000000000080C30100
      000000000000000000C30000000000000000000000FF00000000000000000000
      003C0000000000000000000080000100000000000000000081E7810000000000
      00000000E3FFC7000000000000000000000000FF81FF000000800001000000FF
      81FF0000001FFFF8000000FF81FF000000000000000000FF18FF000000480012
      000000C01803000000400002000000801801000000266664000000807E010000
      0000000000000088FF11000000C000030000008781E1000000F718EF00000083
      00C1000000F0000F000000C300C3000000F0000F000000E318C7000000F0000F
      000000E318C7000000FFFFFF000000C300C3000000FFBDFF0000008300C10000
      00FFBDFF0000008781E1000000FF99FF00000088FF11000000FF81FF00000080
      7E01000000FFC3FF000000801801000000FFE7FF000000C01803000000800001
      000000FF18FF000000BFFFFD000000FF81FF000000A00005000000FF81FF0000
      00BFFFFD000000FF81FF00000080000100000000000000000000000000000000
      000000000000}
  end
  object BalloonHint: TBalloonHint
    Images = imageHint
    Left = 619
    Top = 201
  end
  object imageHint: TImageList
    Left = 618
    Top = 148
    Bitmap = {
      494C010102000800040010001000FFFFFFFFFF10FFFFFFFFFFFFFFFF424D3600
      0000000000003600000028000000400000001000000001002000000000000010
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000EAE0D700EAE0D70000000000000000000000
      000000000000000000000000000000000000000000FF000000FF000000FF0000
      00FFD8D8FD008181FD004444FD002828FD002828FD004444FD008282FD00D8D8
      FD00000000FF000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DECEBE00A272460081420500804000008040000081420500A2744700DECE
      BF0000000000000000000000000000000000000000FF000000FF000000FF7C7C
      FD002020FD001F1FFF001F1FFF002929FF002828FF001F1FFF001F1FFF002020
      FD007F7FFD00000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B48F
      6B008040000085480D00AC835B00C5A88C00C4A78B00AC835A0085480C008040
      0000B6926E00000000000000000000000000000000FF000000FF5858FD001F1F
      FF001F1FFF001F1FFF002323FF00E6E6FF00E6E6FF002323FF001F1FFF001F1F
      FF001F1FFF005959FD00000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000B48F6A008040
      0000A97E5500000000000000000000000000000000000000000000000000A87B
      520080400000B6926E000000000000000000000000FF7B7BFD001F1FFF001F1F
      FF001F1FFF001F1FFF002121FF00D0D0FF00D0D0FF002121FF001F1FFF001F1F
      FF001F1FFF001F1FFF007F7FFD00000000FF0000000000000000000000000000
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
      570080400000B48F6B000000000000000000000000FF7878FD001F1FFF001F1F
      FF001F1FFF001F1FFF007171FF00FFFFFF00FFFFFF007171FF001F1FFF001F1F
      FF001F1FFF001F1FFF007C7CFD00000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      000000000000000000000000000000000000000000000000000000000000B38E
      68008040000086490E00AD845D00C5A88D00C5A88D00AD845D0086490E008040
      0000B48F6A00000000000000000000000000000000FF000000FF5656FD001F1F
      FF001F1FFF001F1FFF004E4EFF00F8F8FF00F7F7FF004C4CFF001F1FFF001F1F
      FF001F1FFF005757FD00000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000DCCCBB00A172440081420400804000008040000081420400A1724500DDCD
      BC0000000000000000000000000000000000000000FF000000FF000000FF7A7A
      FD001F1FFD001F1FFF001F1FFF002A2AFF002A2AFF001F1FFF001F1FFF002020
      FD007B7BFD00000000FF000000FF000000FF0000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000000000000000000000000000000000000000
      0000000000000000000000000000EAE0D600EAE0D60000000000000000000000
      000000000000000000000000000000000000000000FF000000FF000000FF0000
      00FFD5D5FD007F7FFD004343FD002727FD002727FD004343FD008080FD00D6D6
      FD00000000FF000000FF000000FF000000FF0000000000000000000000000000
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
  object actionMappingForm: TActionList
    Images = imagelistMenu
    Left = 730
    Top = 43
    object actMappingForm: TAction
      Caption = 'actMappingForm'
      OnExecute = actMappingFormExecute
    end
    object actCadEmpresa: TAction
      Caption = '2.Empresa'
      OnExecute = actMappingFormExecute
    end
    object actCadEmpresaGrupo: TAction
      Caption = '1.Grupo de Empresa'
      OnExecute = actMappingFormExecute
    end
    object actCadPessoa: TAction
      Caption = '1.Pessoas'
      OnExecute = actMappingFormExecute
    end
    object actCadPessoaCliente: TAction
      Caption = '1.1.Clientes'
      OnExecute = actMappingFormExecute
    end
    object actCadPessoaFornecedor: TAction
      Caption = '1.2.Fornecedor'
      OnExecute = actMappingFormExecute
    end
    object actCadPessoaTransportadora: TAction
      Caption = '1.3.Transportadora'
      OnExecute = actMappingFormExecute
    end
    object actCadPessoaRepresentante: TAction
      Caption = '1.4.Representante'
      OnExecute = actMappingFormExecute
    end
    object actCadPessoaColaborador: TAction
      Caption = '1.5.Colaborador'
      OnExecute = actMappingFormExecute
    end
    object actTabContinente: TAction
      Caption = '1.Continente'
      OnExecute = actMappingFormExecute
    end
    object actTabSubContinente: TAction
      Caption = '1.1.Sub-Continente'
      OnExecute = actMappingFormExecute
    end
    object actTabPais: TAction
      Caption = '2.Pa'#237's'
      OnExecute = actMappingFormExecute
    end
    object actTabEstado: TAction
      Caption = '3.Estado'
      OnExecute = actMappingFormExecute
    end
    object actTabCidade: TAction
      Caption = '4.Cidade'
      OnExecute = actMappingFormExecute
    end
    object actTabRegiao: TAction
      Caption = '5.Regi'#227'o'
      OnExecute = actMappingFormExecute
    end
    object actTabMicrorregiao: TAction
      Caption = '5.1.Microrregi'#227'o'
      OnExecute = actMappingFormExecute
    end
    object actTabCondPag: TAction
      Caption = '6.Condi'#231#227'o de Pagamento'
      OnExecute = actMappingFormExecute
    end
    object actPcpGeraLote: TAction
      Caption = '1.Gerar lote de produ'#231#227'o'
      Visible = False
      OnExecute = actMappingFormExecute
    end
  end
end
