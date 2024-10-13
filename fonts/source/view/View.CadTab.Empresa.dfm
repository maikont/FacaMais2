inherited ViewCadTabEmpresa: TViewCadTabEmpresa
  Caption = '[1.2.2] Empresa'
  ClientHeight = 572
  ClientWidth = 1270
  ExplicitWidth = 1286
  ExplicitHeight = 611
  TextHeight = 15
  inherited panelToolBarFundo: TPanel
    Width = 1270
    ExplicitWidth = 1001
    inherited panelTb: TPanel
      Width = 1268
      ExplicitWidth = 999
      inherited panelTbHelp: TPanel
        Left = 1168
        TabOrder = 5
        ExplicitLeft = 899
      end
      inherited dbeditCadNome: TDBEdit
        TabOrder = 3
      end
      inherited buttonGerarId: TBitBtn
        Visible = False
      end
      inherited dbcheckboxINATIVO: TDBCheckBox
        TabOrder = 4
      end
    end
  end
  inherited panelControleFundo: TPanel
    Top = 523
    Width = 1270
    ExplicitTop = 506
    ExplicitWidth = 1001
    inherited panelCtrl: TPanel
      Width = 1268
      ExplicitWidth = 999
    end
  end
  inherited panelLine02: TPanel
    Top = 519
    Width = 1270
    ExplicitTop = 502
    ExplicitWidth = 1001
  end
  inherited catCadastro: TCategoryButtons
    Width = 1270
    Categories = <
      item
        Color = 16053492
        Collapsed = False
        Items = <
          item
            Caption = '&1.Cadastro'
          end
          item
            Caption = '&2.Op'#231#245'es'
          end>
        VisibleGutter = False
      end>
  end
  inherited cardpanelCadastro: TCardPanel
    Width = 1270
    Height = 434
    ExplicitLeft = 0
    ExplicitTop = 638
    ExplicitWidth = 1270
    ExplicitHeight = 0
    inherited cardCadastro: TCard
      Width = 1270
      Height = 434
      ExplicitLeft = 1
      ExplicitTop = 1
      ExplicitWidth = 1268
      ExplicitHeight = 197
      inherited groupCadastro: TGroupBox
        Width = 1264
        Height = 433
        ExplicitLeft = 3
        ExplicitTop = 1
        ExplicitWidth = 1264
        ExplicitHeight = 428
        object groupDadosPrincipais: TGroupBox
          AlignWithMargins = True
          Left = 5
          Top = 20
          Width = 1254
          Height = 408
          CustomHint = BalloonHint
          Align = alClient
          Caption = '  Dados principais  '
          Color = clBtnFace
          DefaultHeaderFont = False
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = 4143160
          HeaderFont.Height = -12
          HeaderFont.Name = 'Segoe UI'
          HeaderFont.Style = [fsBold]
          ParentColor = False
          TabOrder = 0
          ExplicitLeft = 3
          ExplicitTop = 3
          ExplicitWidth = 987
          ExplicitHeight = 416
          object labelID_EMPRESA_GRUPO: TLabel
            Left = 10
            Top = 20
            Width = 97
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Grupo Empresarial'
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 4143160
            Font.Height = -12
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
          end
          object labelNOME: TLabel
            Left = 10
            Top = 60
            Width = 65
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Raz'#227'o Social'
          end
          object labelFANTASIA: TLabel
            Left = 432
            Top = 60
            Width = 43
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Fantasia'
          end
          object labelSIGLA: TLabel
            Left = 738
            Top = 60
            Width = 25
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Sigla'
          end
          object labelCNPJ: TLabel
            Left = 267
            Top = 20
            Width = 27
            Height = 15
            CustomHint = BalloonHint
            Caption = 'CNPJ'
          end
          object labelIE: TLabel
            Left = 432
            Top = 20
            Width = 71
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Insc. Estadual'
          end
          object labelID_ENQUADRAMENTO: TLabel
            Left = 644
            Top = 20
            Width = 85
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Enquadramento'
          end
          object labelDATA_FUNDACAO: TLabel
            Left = 558
            Top = 20
            Width = 79
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Data Funda'#231#227'o'
          end
          object labelLOOGRADOURO: TLabel
            Left = 116
            Top = 100
            Width = 49
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Endere'#231'o'
          end
          object labelNUMERO: TLabel
            Left = 432
            Top = 100
            Width = 44
            Height = 15
            CustomHint = BalloonHint
            Caption = 'N'#250'mero'
          end
          object labelCOMPLEMENTO: TLabel
            Left = 508
            Top = 100
            Width = 77
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Complemento'
          end
          object labelBAIRRO: TLabel
            Left = 664
            Top = 100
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
            Left = 10
            Top = 140
            Width = 37
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Cidade'
          end
          object labelID_ESTADO: TLabel
            Left = 299
            Top = 140
            Width = 35
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Estado'
          end
          object labelID_PAIS: TLabel
            Left = 588
            Top = 140
            Width = 21
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Pa'#237's'
          end
          object labelEMAIL: TLabel
            Left = 180
            Top = 180
            Width = 34
            Height = 15
            CustomHint = BalloonHint
            Caption = 'E-mail'
          end
          object labelLOGOTIPO: TLabel
            Left = 652
            Top = 180
            Width = 48
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Logotipo'
          end
          object labelEMAIL_PED: TLabel
            Left = 180
            Top = 260
            Width = 124
            Height = 15
            CustomHint = BalloonHint
            Caption = 'E-mail Pedido (receber)'
          end
          object labelEMAIL_NFE: TLabel
            Left = 180
            Top = 220
            Width = 113
            Height = 15
            CustomHint = BalloonHint
            Caption = 'E-mail NF-e (receber)'
          end
          object dbeditNOME: TDBEdit
            Left = 10
            Top = 75
            Width = 417
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 4143160
            Font.Height = -12
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
            TabOrder = 7
          end
          object dbeditID_EMPRESA_GRUPO: TDBEdit
            Left = 10
            Top = 35
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 0
            OnEnter = dbeditID_EMPRESA_GRUPOEnter
            OnExit = dbeditID_EMPRESA_GRUPOExit
            OnKeyDown = dbeditID_EMPRESA_GRUPOKeyDown
          end
          object editEMPRESA_GRUPO: TEdit
            Left = 61
            Top = 35
            Width = 200
            Height = 23
            Cursor = crHandPoint
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 16766122
            TabOrder = 1
          end
          object dbeditCNPJ: TDBEdit
            Left = 267
            Top = 35
            Width = 130
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 2
          end
          object dbeditIE: TDBEdit
            Left = 432
            Top = 35
            Width = 120
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 4
          end
          object dbdateDATA_FUNDACAO: TJvDBDateEdit
            Left = 558
            Top = 35
            Width = 80
            Height = 23
            CustomHint = BalloonHint
            ShowButton = False
            ShowNullDate = False
            StartOfWeek = Sun
            Weekends = [Sun, Sat]
            TabOrder = 5
          end
          object dbcomboboxID_ENQUADRAMENTO: TDBComboBox
            Left = 644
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
            TabOrder = 6
          end
          object dbeditFANTASIA: TDBEdit
            Left = 432
            Top = 75
            Width = 300
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 8
          end
          object dbeditSIGLA: TDBEdit
            Left = 738
            Top = 75
            Width = 51
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 9
          end
          object dbeditLOGRADOURO: TDBEdit
            Left = 116
            Top = 115
            Width = 310
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 11
          end
          object dbeditNUMERO: TDBEdit
            Left = 432
            Top = 115
            Width = 70
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 12
          end
          object dbeditCOMPLEMENTO: TDBEdit
            Left = 508
            Top = 115
            Width = 150
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 13
          end
          object dbeditBAIRRO: TDBEdit
            Left = 664
            Top = 115
            Width = 125
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 14
          end
          object buttonConsultaCNPJ: TBitBtn
            Left = 397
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
            TabOrder = 3
            OnClick = buttonConsultaCNPJClick
          end
          object dbeditCEP: TDBEdit
            Left = 10
            Top = 115
            Width = 100
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 10
          end
          object dbeditID_CIDADE: TDBEdit
            Left = 10
            Top = 155
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 15
          end
          object editCIDADE: TEdit
            Left = 61
            Top = 155
            Width = 232
            Height = 23
            Cursor = crHandPoint
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 16766378
            TabOrder = 16
          end
          object dbeditID_ESTADO: TDBEdit
            Left = 299
            Top = 155
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 17
          end
          object editESTADO: TEdit
            Left = 350
            Top = 155
            Width = 232
            Height = 23
            Cursor = crHandPoint
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 16766378
            TabOrder = 18
          end
          object dbeditID_PAIS: TDBEdit
            Left = 588
            Top = 155
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 19
          end
          object editPAIS: TEdit
            Left = 639
            Top = 155
            Width = 150
            Height = 23
            Cursor = crHandPoint
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 16766378
            TabOrder = 20
          end
          object dbeditTEL1_NUM: TDBEdit
            Left = 10
            Top = 195
            Width = 135
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 22
            OnEnter = dbeditTEL1_NUMEnter
            OnExit = dbeditTEL1_NUMExit
          end
          object dbeditTEL2_NUM: TDBEdit
            Left = 10
            Top = 235
            Width = 135
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 24
            OnEnter = dbeditTEL1_NUMEnter
            OnExit = dbeditTEL1_NUMExit
          end
          object dbeditTEL3_NUM: TDBEdit
            Left = 10
            Top = 275
            Width = 135
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 26
            OnEnter = dbeditTEL1_NUMEnter
            OnExit = dbeditTEL1_NUMExit
          end
          object dbeditEMAIL: TDBEdit
            Left = 180
            Top = 195
            Width = 402
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecLowerCase
            TabOrder = 27
          end
          object dbimageLOGOTIPO: TDBImage
            Left = 652
            Top = 195
            Width = 137
            Height = 99
            CustomHint = BalloonHint
            TabOrder = 32
            TabStop = False
          end
          object dbeditEMAIL_NFE: TDBEdit
            Left = 180
            Top = 275
            Width = 402
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecLowerCase
            TabOrder = 29
          end
          object dbeditEMAIL_PED: TDBEdit
            Left = 180
            Top = 235
            Width = 402
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecLowerCase
            TabOrder = 28
          end
          object buttonLOGOTIPOClear: TBitBtn
            Left = 627
            Top = 219
            Width = 25
            Height = 25
            Hint = 'Limpar logotipo'
            CustomHint = BalloonHint
            Glyph.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000C20E0000C20E00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFDFAF5FEFDFBFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE2C488C18306CE9C38FEFDFBFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDFBF7DBB66DCD9933F5
              EAD5C68D1AC08000E5CA95FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFF7F0E0F8F0E1E3C78FC08000D1A346D9B366C08000C78D1BFDFBF7FFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF3E7CEC58913C08102D3A54BC08000C0
              8000C08000C08000C08000EAD6ACFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              E1C284C08000C08000C08000C08000C08000C08000C99326EAD4A8F6ECD9FFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFEFDFBFCFAF4F6ECD9DDBB77C3850BC08000C7
              8F1EE7CE9CF3E7CFD4A74FC08102FCF8F1FFFFFFFFFFFFFFFFFFFFFFFFE5CB96
              D8B163FFFFFFFFFFFFF5EBD6E5CA95F4EAD4D6AD5BC08102C08000C18103FAF6
              ECFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFDFBF8F0E1FDFCF8FFFFFFFDFBF7C8
              9021C08000C08000C08000C68C19FEFCF9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFD5A953EDDBB7FFFFFFFFFFFFFAF4E9DDBA74C78F1EC08000C08000E5CB
              96FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFECD9B3C08000C08000C68C19FDFAF5FFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFCE9C39C08000C080
              00E4C993FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFEFDEBDC08000C08000DDBB77FFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFE8D0A0DEBC
              78FBF7EEFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            TabOrder = 31
            OnClick = buttonLOGOTIPOClearClick
          end
          object buttonLOOGOTIPOSelect: TBitBtn
            Left = 627
            Top = 195
            Width = 25
            Height = 25
            Hint = 'Selecionar logotipo'
            CustomHint = BalloonHint
            Glyph.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000C20E0000C20E00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFEFEFCE4C992D6AC58D5AA55D5AA55D5AA55D5
              AA55D5AA55D5AA55D5AA55D5AA55D6AC58E4C993FEFEFCFFFFFFFFFFFFE4C992
              C08000C08000C08000C08000C08000C08000C08000C08000C08000C08000C080
              00C08000E4C993FFFFFFFFFFFFD5AB57C08000C08000C08000C08000C08000C0
              8000C08000C08000C08000C08000C08000C08000DBB66CFFFFFFFFFFFFF9F4E8
              E8D1A2D7AE5DC68C18C08000CA9429F1E3C6F2E5CACE9C38C08000C08000C285
              0AE3C68DFEFEFCFFFFFFFFFFFFEBD6ADEFDEBDFDFCF8FFFEFEF4E9D3FDFBF7F1
              E4C8EFDEBDFFFEFDE7CE9CD3A64DF6EDDBFBF8F0EAD5AAFFFFFFFFFFFFD5AA55
              C08000C2850AD2A448E2C58BDBB76EC18103C08000D5AB57F8F2E4FFFFFFECD9
              B3C78D1BD5AA55FFFFFFFFFFFFD5AA55C08000C08000C08000C08000C08000C0
              8000C08000C08000C3860CCF9E3DC08000C08000D5AA55FFFFFFFFFFFFD5AA55
              C08000C08000C08000C08000C08000C08000C08000C08000C08000C08000C080
              00C08000D5AA55FFFFFFFFFFFFD5AA55C08000C08000D4A74FE6CD9AC89020C0
              8000C08000C08000C08000C08000C08000C08000D5AA55FFFFFFFFFFFFD5AA55
              C08000C08000FBF8F0FFFFFFE6CD9AC08000C08000C08000C08000C08000C080
              00C08000D5AA55FFFFFFFFFFFFD5AA55C08000C08000E7CE9CFBF8F0D4A74FC0
              8000C08000C08000C08000C08000C08000C08000D5AA55FFFFFFFFFFFFD5AB57
              C08000C08000C08000C08000C08000C08000C08000C08000C08000C08000C080
              00C08000D6AC58FFFFFFFFFFFFE4C891C08000C08000C08000C08000C08000C0
              8000C08000C08000C08000C08000C08000C08000E4C992FFFFFFFFFFFFFEFEFC
              E4C891D6AC58D5AA55D5AA55D5AA55D5AA55D5AA55D5AA55D5AA55D5AA55D6AC
              58E4C992FEFEFCFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            TabOrder = 30
            OnClick = buttonLOOGOTIPOSelectClick
          end
          object dbeditTEL1_ROT: TDBEdit
            Left = 10
            Top = 180
            Width = 121
            Height = 13
            Cursor = crArrow
            CustomHint = BalloonHint
            TabStop = False
            AutoSize = False
            BevelInner = bvNone
            BevelOuter = bvNone
            BorderStyle = bsNone
            TabOrder = 21
          end
          object dbeditTEL2_ROT: TDBEdit
            Left = 10
            Top = 220
            Width = 121
            Height = 13
            Cursor = crArrow
            CustomHint = BalloonHint
            TabStop = False
            AutoSize = False
            BevelInner = bvNone
            BevelOuter = bvNone
            BorderStyle = bsNone
            TabOrder = 23
          end
          object dbeditTEL3_ROT: TDBEdit
            Left = 10
            Top = 260
            Width = 121
            Height = 13
            Cursor = crArrow
            CustomHint = BalloonHint
            TabStop = False
            AutoSize = False
            BevelInner = bvNone
            BevelOuter = bvNone
            BorderStyle = bsNone
            TabOrder = 25
          end
        end
      end
    end
    object cardOpcoes: TCard
      Left = 0
      Top = 0
      Width = 1270
      Height = 434
      CustomHint = BalloonHint
      Caption = 'Opcoes'
      CardIndex = 1
      TabOrder = 1
      ExplicitWidth = 185
      ExplicitHeight = 41
      object panelOpcoesA: TPanel
        Left = 0
        Top = 0
        Width = 1270
        Height = 201
        CustomHint = BalloonHint
        Align = alTop
        BevelOuter = bvNone
        TabOrder = 0
        ExplicitTop = 8
        ExplicitWidth = 1268
        object groupOpcoesOrcamento: TGroupBox
          AlignWithMargins = True
          Left = 749
          Top = 3
          Width = 518
          Height = 195
          CustomHint = BalloonHint
          Align = alRight
          Caption = '  Op'#231#245'es do Or'#231'amento  '
          DefaultHeaderFont = False
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = 4143160
          HeaderFont.Height = -12
          HeaderFont.Name = 'Segoe UI'
          HeaderFont.Style = [fsBold]
          TabOrder = 0
          ExplicitLeft = 747
          object labelORCAMENTO_PASTA: TLabel
            Left = 10
            Top = 20
            Width = 174
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Pasta de or'#231'amentos (salvar em:)'
          end
          object labelORCAMENTO_FORMATO_NOME: TLabel
            Left = 10
            Top = 60
            Width = 122
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Formato nome arquivo'
          end
          object labelORCAMENTO_OBSER: TLabel
            Left = 10
            Top = 100
            Width = 145
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Observa'#231#245'es do or'#231'amento'
          end
          object dbeditORCAMENTO_PASTA: TDBEdit
            Left = 10
            Top = 35
            Width = 475
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 0
          end
          object dbmemoORCAMENTO_OBSER: TDBMemo
            Left = 10
            Top = 115
            Width = 500
            Height = 65
            CustomHint = BalloonHint
            TabOrder = 3
          end
          object dbeditORCAMENTO_ARQ_PREFIX: TDBEdit
            Left = 10
            Top = 75
            Width = 145
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 2
          end
          object buttonOpenFolder: TBitBtn
            Left = 485
            Top = 34
            Width = 25
            Height = 25
            CustomHint = BalloonHint
            Glyph.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000C20E0000C20E00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF64CBF36FD7FD
              69D7FF62D5FF5CD3FF55D1FF4ECFFF48CCFF41CAFF3BC8FF34C7FF2EC5FF28C4
              FF62D1FFFFFFFFFFFFFF41B2DE7DDDFF76DBFF6FD9FF68D7FF61D5FF5AD3FF53
              D1FF4CCFFF45CDFF3ECBFF37C9FF30C7FF2AC5FFEAF9FFFFFFFF1B9CD084DFFF
              7DDDFF76DBFF6FD9FF68D7FF61D5FF5AD3FF53D1FF4CCFFF45CDFF3ECBFF37C9
              FF30C7FFA0E5FFFFFFFF139DD48FDDFA84DFFF7DDDFF76DBFF6FD9FF68D7FF61
              D5FF5AD3FF53D1FF4CCFFF45CDFF3ECBFF37C9FF54D1FFFFFFFF15A3D998DCF7
              8BE1FF84DFFF7DDDFF76DBFF6FD9FF68D7FF61D5FF5AD3FF53D1FF4CCFFF45CD
              FF3ECBFF37C9FFD9F5FF17A9E09CDCF699E5FF8BE1FF84DFFF7DDDFF76DBFF6F
              D9FF68D7FF61D5FF5AD3FF53D1FF4CCFFF45CDFF3ECBFF90E1FF17AFE59EDDF7
              B8EDFF92E3FF8BE1FF84DFFF7DDDFF76DBFF6FD9FF68D7FF61D5FF5AD3FF53D1
              FF4CCFFF45CDFF52D1FF18B5ECA0E0F9D9F3FFAFEAFFA6E7FFA0E6FF9BE5FF95
              E3FF8FE1FF89DFFF83DEFF77D9FF4CCAFC5DD0FD7CDCFFA0E6FF1BBCF283DAFA
              DCF3FFD9F1FFD6F1FFD4F0FFD2F0FFCFF0FFCDEFFFCAEEFFC8EDFFACE2FF27B4
              FA77D0FBFFFFFFFFFFFF1CC0F710BCF75ACCFB60CDFC5ECCFC5CCAFC59C9FD58
              C8FD55C8FD53C6FD50C5FD4CC3FE11B0FC8CD9FEFFFFFFFFFFFF1DC1F710BDF7
              0FBCF70EBAF80DB9F80DB8F93DC5FAA3E3FDADE6FDADE6FDADE5FEACE5FEB6E7
              FEF8FDFFFFFFFFFFFFFF6AD7F921C2F820C1F81FC0F825C0F97EDAFBF9FDFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            TabOrder = 1
            OnClick = buttonOpenFolderClick
          end
        end
        object groupMargens: TGroupBox
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 740
          Height = 195
          CustomHint = BalloonHint
          Align = alClient
          Caption = '  Margens e valores para c'#225'lculo de custo  '
          DefaultHeaderFont = False
          HeaderFont.Charset = DEFAULT_CHARSET
          HeaderFont.Color = 4143160
          HeaderFont.Height = -12
          HeaderFont.Name = 'Segoe UI'
          HeaderFont.Style = [fsBold]
          TabOrder = 1
          ExplicitWidth = 738
          object panelCTO_OPER: TPanel
            Left = 10
            Top = 18
            Width = 73
            Height = 45
            CustomHint = BalloonHint
            BevelKind = bkFlat
            BevelOuter = bvNone
            TabOrder = 0
            object labelCTO_OPER: TLabel
              Left = 0
              Top = 0
              Width = 69
              Height = 15
              Margins.Bottom = 0
              CustomHint = BalloonHint
              Align = alTop
              Caption = 'Operacional'
              ExplicitWidth = 64
            end
            object labelCTO_OPER_V: TLabel
              AlignWithMargins = True
              Left = 3
              Top = 15
              Width = 6
              Height = 23
              Margins.Top = 0
              Margins.Right = 0
              CustomHint = BalloonHint
              Align = alLeft
              Caption = '$'
              Layout = tlCenter
              ExplicitHeight = 15
            end
            object dbeditCTO_OPER: TDBEdit
              AlignWithMargins = True
              Left = 10
              Top = 15
              Width = 56
              Height = 23
              Margins.Left = 1
              Margins.Top = 0
              CustomHint = BalloonHint
              Align = alClient
              TabOrder = 0
            end
          end
          object panelCTO_COM: TPanel
            Left = 84
            Top = 18
            Width = 73
            Height = 45
            CustomHint = BalloonHint
            BevelKind = bkFlat
            BevelOuter = bvNone
            TabOrder = 1
            object labelCTO_COM: TLabel
              Left = 0
              Top = 0
              Width = 69
              Height = 15
              Margins.Bottom = 0
              CustomHint = BalloonHint
              Align = alTop
              Caption = 'Comiss'#227'o'
              ExplicitWidth = 52
            end
            object labelCTO_COM_P: TLabel
              AlignWithMargins = True
              Left = 3
              Top = 15
              Width = 10
              Height = 23
              Margins.Top = 0
              Margins.Right = 0
              CustomHint = BalloonHint
              Align = alLeft
              Caption = '%'
              Layout = tlCenter
              ExplicitHeight = 15
            end
            object dbeditCTO_COM: TDBEdit
              AlignWithMargins = True
              Left = 14
              Top = 15
              Width = 52
              Height = 23
              Margins.Left = 1
              Margins.Top = 0
              CustomHint = BalloonHint
              Align = alClient
              TabOrder = 0
            end
          end
          object panelCTO_FRETE: TPanel
            Left = 158
            Top = 18
            Width = 73
            Height = 45
            CustomHint = BalloonHint
            BevelKind = bkFlat
            BevelOuter = bvNone
            TabOrder = 2
            object labelCTO_FRETE: TLabel
              Left = 0
              Top = 0
              Width = 69
              Height = 15
              Margins.Bottom = 0
              CustomHint = BalloonHint
              Align = alTop
              Caption = 'Frete'
              ExplicitWidth = 26
            end
            object labelCTO_FRETE_P: TLabel
              AlignWithMargins = True
              Left = 3
              Top = 15
              Width = 10
              Height = 23
              Margins.Top = 0
              Margins.Right = 0
              CustomHint = BalloonHint
              Align = alLeft
              Caption = '%'
              Layout = tlCenter
              ExplicitHeight = 15
            end
            object dbeditCTO_FRETE: TDBEdit
              AlignWithMargins = True
              Left = 14
              Top = 15
              Width = 52
              Height = 23
              Margins.Left = 1
              Margins.Top = 0
              CustomHint = BalloonHint
              Align = alClient
              TabOrder = 0
            end
          end
          object panelCTO_FIN: TPanel
            Left = 232
            Top = 18
            Width = 73
            Height = 45
            CustomHint = BalloonHint
            BevelKind = bkFlat
            BevelOuter = bvNone
            TabOrder = 3
            object labelCTO_FIN: TLabel
              Left = 0
              Top = 0
              Width = 69
              Height = 15
              Margins.Bottom = 0
              CustomHint = BalloonHint
              Align = alTop
              Caption = 'Financeiro'
              ExplicitWidth = 55
            end
            object labelCTO_FIN_P: TLabel
              AlignWithMargins = True
              Left = 3
              Top = 15
              Width = 10
              Height = 23
              Margins.Top = 0
              Margins.Right = 0
              CustomHint = BalloonHint
              Align = alLeft
              Caption = '%'
              Layout = tlCenter
              ExplicitHeight = 15
            end
            object dbeditCTO_FIN: TDBEdit
              AlignWithMargins = True
              Left = 14
              Top = 15
              Width = 52
              Height = 23
              Margins.Left = 1
              Margins.Top = 0
              CustomHint = BalloonHint
              Align = alClient
              TabOrder = 0
            end
          end
          object panelCTO_LUCRO: TPanel
            Left = 306
            Top = 18
            Width = 73
            Height = 45
            CustomHint = BalloonHint
            BevelKind = bkFlat
            BevelOuter = bvNone
            TabOrder = 4
            object labelCTO_LUCRO: TLabel
              Left = 0
              Top = 0
              Width = 69
              Height = 15
              Margins.Bottom = 0
              CustomHint = BalloonHint
              Align = alTop
              Caption = 'Lucro'
              ExplicitWidth = 30
            end
            object labelCTO_LUCRO_P: TLabel
              AlignWithMargins = True
              Left = 3
              Top = 15
              Width = 10
              Height = 23
              Margins.Top = 0
              Margins.Right = 0
              CustomHint = BalloonHint
              Align = alLeft
              Caption = '%'
              Layout = tlCenter
              ExplicitHeight = 15
            end
            object dbeditCTO_LUCRO: TDBEdit
              AlignWithMargins = True
              Left = 14
              Top = 15
              Width = 52
              Height = 23
              Margins.Left = 1
              Margins.Top = 0
              CustomHint = BalloonHint
              Align = alClient
              TabOrder = 0
            end
          end
          object panelCTO_MAR_NEG: TPanel
            Left = 380
            Top = 18
            Width = 73
            Height = 45
            CustomHint = BalloonHint
            BevelKind = bkFlat
            BevelOuter = bvNone
            TabOrder = 5
            object labelCTO_MAR_NEG: TLabel
              Left = 0
              Top = 0
              Width = 69
              Height = 15
              Margins.Bottom = 0
              CustomHint = BalloonHint
              Align = alTop
              Caption = 'Marg. Neg.'
              ExplicitWidth = 59
            end
            object labelCTO_MAR_NEG_P: TLabel
              AlignWithMargins = True
              Left = 3
              Top = 15
              Width = 10
              Height = 23
              Margins.Top = 0
              Margins.Right = 0
              CustomHint = BalloonHint
              Align = alLeft
              Caption = '%'
              Layout = tlCenter
              ExplicitHeight = 15
            end
            object dbeditCTO_MAR_NEG: TDBEdit
              AlignWithMargins = True
              Left = 14
              Top = 15
              Width = 52
              Height = 23
              Margins.Left = 1
              Margins.Top = 0
              CustomHint = BalloonHint
              Align = alClient
              TabOrder = 0
            end
          end
        end
      end
    end
  end
  inherited panelbarCadastro: TPanel
    Top = 497
    Width = 1270
    ExplicitTop = 497
    ExplicitWidth = 1270
    inherited labelStbarCadastro: TLabel
      Width = 1270
    end
  end
end
