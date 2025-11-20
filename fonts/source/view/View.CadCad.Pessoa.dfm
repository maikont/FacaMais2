inherited ViewCadCadPessoa: TViewCadCadPessoa
  Caption = '[1.1.1] Cadastro de Pessoa'
  ClientHeight = 631
  ExplicitHeight = 670
  TextHeight = 15
  inherited panelToolBarFundo: TPanel
    ExplicitWidth = 1344
    inherited panelTb: TPanel
      ExplicitWidth = 1342
      inherited panelTbHelp: TPanel
        TabOrder = 0
        ExplicitLeft = 1242
        inherited panelLegenda: TPanel
          inherited labelAcao: TLabel
            Width = 66
            Height = 17
          end
        end
      end
      inherited editCadCodigo: TEdit
        TabOrder = 3
      end
      inherited checkboxInativo: TCheckBox
        TabOrder = 5
      end
      inherited editCadNome: TEdit
        TabOrder = 4
      end
    end
  end
  inherited panelControleFundo: TPanel
    Top = 582
    TabOrder = 4
    ExplicitTop = 582
    ExplicitWidth = 1344
    inherited panelCtrl: TPanel
      ExplicitWidth = 1342
    end
  end
  inherited panelLine02: TPanel
    Top = 559
    TabOrder = 2
    ExplicitTop = 559
    ExplicitWidth = 1344
  end
  inherited panelbarCadastro: TPanel
    Top = 563
    ExplicitTop = 563
    ExplicitWidth = 1344
    inherited labelStbarCadastro: TLabel
      Width = 1344
      Height = 19
    end
  end
  inherited pageCadastro: TPageControl
    Height = 510
    ActivePage = tabCadastro
    TabOrder = 1
    ExplicitWidth = 1338
    ExplicitHeight = 510
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      object panelCadDados01: TPanel
        Left = 0
        Top = 0
        Width = 1330
        Height = 480
        CustomHint = BalloonHint
        Align = alClient
        BevelOuter = bvNone
        TabOrder = 0
        object panelCadDados02: TPanel
          Left = 0
          Top = 0
          Width = 1330
          Height = 480
          CustomHint = BalloonHint
          Align = alClient
          BevelOuter = bvNone
          TabOrder = 0
          object panelDadosPrincipais: TPanel
            Left = 0
            Top = 0
            Width = 640
            Height = 480
            CustomHint = BalloonHint
            Align = alLeft
            BevelOuter = bvNone
            TabOrder = 0
            object groupDadosPrincipais: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 58
              Width = 634
              Height = 228
              CustomHint = BalloonHint
              Align = alTop
              Caption = '  Dados principais  '
              Color = 16382457
              DefaultHeaderFont = False
              HeaderFont.Charset = DEFAULT_CHARSET
              HeaderFont.Color = 4143160
              HeaderFont.Height = -12
              HeaderFont.Name = 'Segoe UI'
              HeaderFont.Style = [fsBold]
              ParentBackground = False
              ParentColor = False
              TabOrder = 1
              ExplicitTop = 53
              object labelNOME: TLabel
                Left = 10
                Top = 60
                Width = 65
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Raz'#227'o Social'
              end
              object labelFANTASIA: TLabel
                Left = 365
                Top = 60
                Width = 43
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Fantasia'
              end
              object labelSIGLA: TLabel
                Left = 560
                Top = 20
                Width = 25
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Sigla'
              end
              object labelCNPJ: TLabel
                Left = 10
                Top = 20
                Width = 27
                Height = 15
                CustomHint = BalloonHint
                Caption = 'CNPJ'
              end
              object labelIE: TLabel
                Left = 170
                Top = 20
                Width = 71
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Insc. Estadual'
              end
              object labelID_ENQUADRAMENTO: TLabel
                Left = 410
                Top = 20
                Width = 85
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Enquadramento'
              end
              object labelDATA_FUNDACAO: TLabel
                Left = 300
                Top = 20
                Width = 79
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Data Funda'#231#227'o'
              end
              object labelLOOGRADOURO: TLabel
                Left = 95
                Top = 100
                Width = 49
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Endere'#231'o'
              end
              object labelNUMERO: TLabel
                Left = 400
                Top = 100
                Width = 44
                Height = 15
                CustomHint = BalloonHint
                Caption = 'N'#250'mero'
              end
              object labelCOMPLEMENTO: TLabel
                Left = 460
                Top = 100
                Width = 77
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Complemento'
              end
              object labelBAIRRO: TLabel
                Left = 10
                Top = 140
                Width = 31
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Bairro'
              end
              object labelCEP: TLabel
                Left = 10
                Top = 100
                Width = 21
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Cep'
              end
              object labelID_CIDADE: TLabel
                Left = 265
                Top = 140
                Width = 37
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Cidade'
              end
              object labelEMAIL: TLabel
                Left = 375
                Top = 180
                Width = 34
                Height = 15
                CustomHint = BalloonHint
                Caption = 'E-mail'
              end
              object imageCNPJError: TImage
                Left = 141
                Top = 35
                Width = 23
                Height = 23
                CustomHint = BalloonHint
                Center = True
                Picture.Data = {
                  0954506E67496D61676589504E470D0A1A0A0000000D49484452000000100000
                  001008060000001FF3FF61000000097048597300000EC300000EC301C76FA864
                  0000001974455874536F667477617265007777772E696E6B73636170652E6F72
                  679BEE3C1A0000018F4944415478DA6364C003FEDFB0E605D18C1A473FE352C3
                  884BE2E71DA740C6FFFF57800D62FC1FCEAE726003D106FC7F6823F8FB17EB2D
                  2053042AF48EF50F931AA3E6DEB74419F0EB8EE34486FF0C79A82A1927B2A9EC
                  2B2068C0CF5B769A8C8CCC17814CD6FB2F95C0628AE2F740D41FA0570C815EB9
                  82DF80DB8EDB81821E20F6B2FDB160B128C7C550BF31EC6553DBEF82D3801FB7
                  9D7C9918FE6F82F197EC8B03D3314E8BE06A98FEFFF765513BB005C380FF5743
                  D97EB3BDB90C64AAE1330008EEB232706833AA6EFF8962C0EF5B8EA5FF1919BA
                  90552ED90F35C011C50060783296B2AAECEB811BF0FF8E9BD8EFFFBF41D1C68F
                  ACF0F2033D30ADAB70093DA83EB3FEFEA3CEA875F839D8805FB71DE700A96406
                  9200E31C36D57DA98CBF6EDB193230309F068A30A32B79FD51144C8BF2BFC666
                  C23F60889A3302A36D07D019EED854AC3F1A02A603ADD76075C37F06869D4017
                  38BE03B205B129F8F48D0F4CF3717DC2E58FB7201734025D50CB802763E100FF
                  FF3330364162E1BAB3F04F66467E5274B3FFFDFF1194B900081E86C1C4746D22
                  0000000049454E44AE426082}
                Visible = False
              end
              object labelTelefone: TLabel
                Left = 10
                Top = 180
                Width = 49
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Telefones'
              end
              object buttonConsultaCNPJ: TBitBtn
                Left = 140
                Top = 34
                Width = 25
                Height = 25
                CustomHint = BalloonHint
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000C20E0000C20E00000000000000000000FFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFBF7EEEC
                  D9B3EBD7AFFAF5EAFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFE6CD9BC3860DC18306C18306C3860CE7CF9FFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEEDEBCC08102C18205EE
                  DDBBEEDDBBC18205C08102F0E2C4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFD5AB56C08000E5CB97F5ECD8F5ECD8E5CB97C08000D6AC59FFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFEFDFBEE0C080F2E6CCCF9E3CC08000D0A041DB
                  B66CDBB66CD0A040C08000CE9C38F2E5CBE0C080F1E2C5FFFFFFE3C78EC08000
                  C08000E1C284D8B163C08000C08000DBB66CDBB66CC08000C08000D8B061E0C0
                  81C08000C08001E6CD9AC68C19C08000C08000CC9932F3E7CEC28408C08000D8
                  B060D8B060C08000C28409F4EAD4CC9830C08000C08000C78F1EC48811C08000
                  C08000C08000E3C78EECDAB4C78D1BC08000C08000C89122EFE0C0E2C58AC080
                  00C08000C08000C58A14DCB871C08000C08000C08000C08001D8B163F3E6CDF4
                  EAD4F5EBD7F3E7CFD8B061C08000C08000C08000C08000DFBE7DFFFEFDE6CC98
                  D09F3FC08000C08000C08000C08000C18205C18205C08000C08000C08000C080
                  00C78E1CE7CE9DFFFEFEFFFFFFFFFFFFFCF9F3C28409C08000C08000C08000C0
                  8000C08000C08000C08000C08000C08000E3C78FFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFDAB56BC08000C08000C08000C08000C08000C48912D4A952C88F1FD8B1
                  62FDFCF8FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFCF8D7AE5DC08001C08000C0
                  8000C89020F2E5CBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFF6EDDBEBD6ADEFDEBDFEFDFAFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
                TabOrder = 1
              end
              object dbeditNOME: TDBEdit
                Left = 10
                Top = 75
                Width = 350
                Height = 23
                CustomHint = BalloonHint
                CharCase = ecUpperCase
                Font.Charset = DEFAULT_CHARSET
                Font.Color = 4143160
                Font.Height = -12
                Font.Name = 'Segoe UI Semibold'
                Font.Style = []
                ParentFont = False
                TabOrder = 6
              end
              object dbeditCNPJ: TDBEdit
                Left = 10
                Top = 35
                Width = 130
                Height = 23
                CustomHint = BalloonHint
                TabOrder = 0
              end
              object dbeditIE: TDBEdit
                Left = 170
                Top = 35
                Width = 120
                Height = 23
                CustomHint = BalloonHint
                TabOrder = 2
              end
              object dbdateDATA_FUNDACAO: TJvDBDateEdit
                Left = 300
                Top = 35
                Width = 100
                Height = 23
                CustomHint = BalloonHint
                ShowButton = False
                ShowNullDate = False
                StartOfWeek = Sun
                Weekends = [Sun, Sat]
                TabOrder = 3
              end
              object dbcomboboxID_ENQUADRAMENTO: TDBComboBox
                Left = 410
                Top = 35
                Width = 145
                Height = 23
                CustomHint = BalloonHint
                Style = csDropDownList
                Items.Strings = (
                  '0.N'#227'o informado'
                  '1.Geral'
                  '2.Simples Nacional'
                  '3.N'#227'o se aplica')
                TabOrder = 4
              end
              object dbeditFANTASIA: TDBEdit
                Left = 365
                Top = 75
                Width = 250
                Height = 23
                CustomHint = BalloonHint
                CharCase = ecUpperCase
                TabOrder = 7
              end
              object dbeditSIGLA: TDBEdit
                Left = 560
                Top = 35
                Width = 55
                Height = 23
                CustomHint = BalloonHint
                CharCase = ecUpperCase
                TabOrder = 5
              end
              object dbeditLOGRADOURO: TDBEdit
                Left = 95
                Top = 115
                Width = 300
                Height = 23
                CustomHint = BalloonHint
                CharCase = ecUpperCase
                TabOrder = 9
              end
              object dbeditNUMERO: TDBEdit
                Left = 400
                Top = 115
                Width = 55
                Height = 23
                CustomHint = BalloonHint
                CharCase = ecUpperCase
                TabOrder = 10
              end
              object dbeditCOMPLEMENTO: TDBEdit
                Left = 460
                Top = 115
                Width = 155
                Height = 23
                CustomHint = BalloonHint
                CharCase = ecUpperCase
                TabOrder = 11
              end
              object dbeditBAIRRO: TDBEdit
                Left = 10
                Top = 155
                Width = 250
                Height = 23
                CustomHint = BalloonHint
                CharCase = ecUpperCase
                TabOrder = 12
              end
              object dbeditCEP: TDBEdit
                Left = 10
                Top = 115
                Width = 80
                Height = 23
                CustomHint = BalloonHint
                TabOrder = 8
              end
              object dbeditID_CIDADE: TDBEdit
                Left = 265
                Top = 155
                Width = 60
                Height = 23
                CustomHint = BalloonHint
                TabOrder = 13
              end
              object editCIDADE: TEdit
                Left = 325
                Top = 155
                Width = 290
                Height = 23
                Cursor = crHandPoint
                CustomHint = BalloonHint
                TabStop = False
                CharCase = ecUpperCase
                Color = 16766378
                TabOrder = 14
              end
              object dbeditTEL1_NUM: TDBEdit
                Left = 10
                Top = 195
                Width = 120
                Height = 23
                CustomHint = BalloonHint
                TabOrder = 15
              end
              object dbeditTEL2_NUM: TDBEdit
                Left = 130
                Top = 195
                Width = 120
                Height = 23
                CustomHint = BalloonHint
                TabOrder = 16
              end
              object dbeditTEL3_NUM: TDBEdit
                Left = 250
                Top = 195
                Width = 120
                Height = 23
                CustomHint = BalloonHint
                TabOrder = 17
              end
              object dbeditEMAIL: TDBEdit
                Left = 375
                Top = 195
                Width = 240
                Height = 23
                CustomHint = BalloonHint
                CharCase = ecLowerCase
                TabOrder = 18
              end
            end
            object groupboxRelacionamento: TGroupBox
              AlignWithMargins = True
              Left = 3
              Top = 3
              Width = 634
              Height = 49
              CustomHint = BalloonHint
              Align = alTop
              Caption = '  Relacionamento  '
              DefaultHeaderFont = False
              HeaderFont.Charset = DEFAULT_CHARSET
              HeaderFont.Color = 4143160
              HeaderFont.Height = -12
              HeaderFont.Name = 'Segoe UI'
              HeaderFont.Style = [fsBold]
              TabOrder = 0
              object dbcheckboxEmpresaGrupo: TDBCheckBox
                AlignWithMargins = True
                Left = 10
                Top = 20
                Width = 130
                Height = 24
                Margins.Left = 8
                CustomHint = BalloonHint
                TabStop = False
                Align = alLeft
                Caption = '0.Empresa do Grupo'
                Font.Charset = ANSI_CHARSET
                Font.Color = 4144959
                Font.Height = -12
                Font.Name = 'Segoe UI Semibold'
                Font.Style = []
                ParentFont = False
                TabOrder = 0
                ValueChecked = 'S'
                ValueUnchecked = 'N'
                ExplicitHeight = 19
              end
              object dbcheckboxCliente: TDBCheckBox
                AlignWithMargins = True
                Left = 146
                Top = 20
                Width = 65
                Height = 24
                CustomHint = BalloonHint
                TabStop = False
                Align = alLeft
                Caption = '1.Cliente'
                Font.Charset = ANSI_CHARSET
                Font.Color = 4144959
                Font.Height = -12
                Font.Name = 'Segoe UI Semibold'
                Font.Style = []
                ParentFont = False
                TabOrder = 1
                ValueChecked = 'S'
                ValueUnchecked = 'N'
                ExplicitHeight = 19
              end
              object dbcheckboxFornecedor: TDBCheckBox
                AlignWithMargins = True
                Left = 217
                Top = 20
                Width = 90
                Height = 24
                CustomHint = BalloonHint
                TabStop = False
                Align = alLeft
                Caption = '2.Fornecedor'
                Font.Charset = ANSI_CHARSET
                Font.Color = 4144959
                Font.Height = -12
                Font.Name = 'Segoe UI Semibold'
                Font.Style = []
                ParentFont = False
                TabOrder = 2
                ValueChecked = 'S'
                ValueUnchecked = 'N'
                ExplicitHeight = 19
              end
              object dbcheckboxTransportadora: TDBCheckBox
                AlignWithMargins = True
                Left = 313
                Top = 20
                Width = 110
                Height = 24
                CustomHint = BalloonHint
                TabStop = False
                Align = alLeft
                Caption = '3.Transportadora'
                Font.Charset = ANSI_CHARSET
                Font.Color = 4144959
                Font.Height = -12
                Font.Name = 'Segoe UI Semibold'
                Font.Style = []
                ParentFont = False
                TabOrder = 3
                ValueChecked = 'S'
                ValueUnchecked = 'N'
                ExplicitHeight = 19
              end
              object dbcheckboxRepresentante: TDBCheckBox
                AlignWithMargins = True
                Left = 429
                Top = 20
                Width = 100
                Height = 24
                CustomHint = BalloonHint
                TabStop = False
                Align = alLeft
                Caption = '4.Representante'
                Font.Charset = ANSI_CHARSET
                Font.Color = 4144959
                Font.Height = -12
                Font.Name = 'Segoe UI Semibold'
                Font.Style = []
                ParentFont = False
                TabOrder = 4
                ValueChecked = 'S'
                ValueUnchecked = 'N'
                ExplicitHeight = 19
              end
              object dbcheckboxColaborador: TDBCheckBox
                AlignWithMargins = True
                Left = 535
                Top = 20
                Width = 100
                Height = 24
                CustomHint = BalloonHint
                TabStop = False
                Align = alLeft
                Caption = '5.Colaborador'
                Font.Charset = ANSI_CHARSET
                Font.Color = 4144959
                Font.Height = -12
                Font.Name = 'Segoe UI Semibold'
                Font.Style = []
                ParentFont = False
                TabOrder = 5
                ValueChecked = 'S'
                ValueUnchecked = 'N'
                ExplicitHeight = 19
              end
            end
          end
          object cardCliente: TCardPanel
            AlignWithMargins = True
            Left = 643
            Top = 3
            Width = 684
            Height = 474
            CustomHint = BalloonHint
            Align = alClient
            ActiveCard = Card1
            BevelOuter = bvNone
            TabOrder = 1
            ExplicitLeft = 704
            ExplicitTop = 56
            ExplicitWidth = 300
            ExplicitHeight = 200
            object Card1: TCard
              Left = 0
              Top = 0
              Width = 684
              Height = 474
              CustomHint = BalloonHint
              Caption = 'Card1'
              CardIndex = 0
              TabOrder = 0
              ExplicitWidth = 185
              ExplicitHeight = 41
            end
          end
        end
      end
    end
    object tabContatos: TTabSheet
      CustomHint = BalloonHint
      Caption = '2.Contatos'
      ImageIndex = 1
      object panelCadDados03: TPanel
        Left = 960
        Top = 0
        Width = 370
        Height = 480
        CustomHint = BalloonHint
        Align = alRight
        BevelOuter = bvNone
        TabOrder = 0
      end
    end
  end
end
