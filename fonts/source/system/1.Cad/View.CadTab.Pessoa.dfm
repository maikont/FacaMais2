inherited ViewCadTabPessoa: TViewCadTabPessoa
  Caption = '11.1.Pessoa'
  ClientHeight = 582
  ClientWidth = 1344
  OnResize = FormResize
  ExplicitWidth = 1360
  ExplicitHeight = 621
  TextHeight = 15
  inherited panelTb: TPanel
    Width = 1344
    ExplicitWidth = 1344
    object labelDataCad: TLabel [2]
      Left = 549
      Top = 14
      Width = 51
      Height = 15
      CustomHint = BalloonHint
      Caption = 'Data Cad.'
    end
    object labelDataAlt: TLabel [3]
      Left = 549
      Top = 40
      Width = 45
      Height = 15
      CustomHint = BalloonHint
      Caption = 'Data Alt.'
    end
    object labelUsuarioCad: TLabel [4]
      Left = 725
      Top = 14
      Width = 40
      Height = 15
      CustomHint = BalloonHint
      Caption = 'Usu'#225'rio'
    end
    object labelUsuarioAlt: TLabel [5]
      Left = 725
      Top = 40
      Width = 40
      Height = 15
      CustomHint = BalloonHint
      Caption = 'Usu'#225'rio'
    end
    object labelFaixa: TLabel [6]
      Left = 224
      Top = 14
      Width = 27
      Height = 15
      CustomHint = BalloonHint
      Caption = 'Faixa'
    end
    object labelCodigo: TLabel [7]
      Left = 311
      Top = 14
      Width = 39
      Height = 15
      CustomHint = BalloonHint
      Caption = 'C'#243'digo'
    end
    inherited panelTbLineBot: TPanel
      Width = 1344
      TabOrder = 12
      ExplicitWidth = 1344
    end
    inherited panelTbLineRig: TPanel
      Left = 1343
      ExplicitLeft = 1343
    end
    inherited panelTbLineTop: TPanel
      Width = 1344
      ExplicitWidth = 1344
    end
    inherited panelTbHelp: TPanel
      Left = 1243
      ExplicitLeft = 1243
    end
    inherited buttonBuscar: TBitBtn
      Width = 23
      ExplicitWidth = 23
    end
    object dbeditDATA_CADASTRO: TDBEdit [14]
      Left = 600
      Top = 10
      Width = 120
      Height = 23
      CustomHint = BalloonHint
      AutoSize = False
      CharCase = ecUpperCase
      Color = 13883855
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6122579
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 7
    end
    object dbeditDATA_ATUALIZACAO: TDBEdit [15]
      Left = 600
      Top = 36
      Width = 120
      Height = 23
      CustomHint = BalloonHint
      AutoSize = False
      CharCase = ecUpperCase
      Color = 13883855
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6122579
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 9
    end
    object dbeditUSUARIO_CADASTRO: TDBEdit [16]
      Left = 765
      Top = 10
      Width = 120
      Height = 23
      CustomHint = BalloonHint
      AutoSize = False
      CharCase = ecUpperCase
      Color = 13883855
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6122579
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 8
    end
    object dbeditUSUARIO_ATUALIZACAO: TDBEdit [17]
      Left = 765
      Top = 36
      Width = 120
      Height = 23
      CustomHint = BalloonHint
      AutoSize = False
      CharCase = ecUpperCase
      Color = 13883855
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6122579
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 10
    end
    object dbcheckDesativado: TDBCheckBox [18]
      Left = 465
      Top = 39
      Width = 80
      Height = 17
      CustomHint = BalloonHint
      Caption = 'Desativado'
      TabOrder = 11
      Visible = False
    end
    object dbeditFAIXA: TDBEdit [19]
      Left = 256
      Top = 10
      Width = 50
      Height = 23
      CustomHint = BalloonHint
      AutoSize = False
      CharCase = ecUpperCase
      Color = 13883855
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6122579
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 5
    end
    object dbeditCODIGO: TDBEdit [20]
      Left = 355
      Top = 10
      Width = 100
      Height = 23
      CustomHint = BalloonHint
      AutoSize = False
      CharCase = ecUpperCase
      Color = 13883855
      Font.Charset = DEFAULT_CHARSET
      Font.Color = 6122579
      Font.Height = -12
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      TabOrder = 6
    end
    inherited dbeditCadCodigo: TDBEdit
      AutoSize = False
      ParentFont = False
      TabOrder = 13
    end
    inherited dbeditCadNome: TDBEdit
      AutoSize = False
      ParentFont = False
      TabOrder = 14
    end
  end
  inherited panelLine01: TPanel
    Width = 1344
    ExplicitWidth = 1344
  end
  inherited panelLine02: TPanel
    Top = 530
    Width = 1344
    TabOrder = 3
    ExplicitTop = 530
    ExplicitWidth = 1344
  end
  inherited panelCtrl: TPanel
    Top = 535
    Width = 1344
    TabOrder = 4
    ExplicitTop = 535
    ExplicitWidth = 1344
    inherited panelCtrlRight: TPanel
      Left = 1343
      ExplicitLeft = 1343
    end
    inherited panelCtrlTop: TPanel
      Width = 1344
      ExplicitWidth = 1344
    end
    inherited panelCtrlBottom: TPanel
      Width = 1344
      ExplicitWidth = 1344
    end
  end
  object pagePessoa: TPageControl [4]
    AlignWithMargins = True
    Left = 0
    Top = 81
    Width = 1344
    Height = 449
    Margins.Left = 0
    Margins.Right = 0
    Margins.Bottom = 0
    CustomHint = BalloonHint
    ActivePage = sheetCadastro
    Align = alClient
    TabOrder = 2
    object sheetCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '&1.Cadastro'
      object panelCadCntrl: TPanel
        Left = 0
        Top = 0
        Width = 170
        Height = 419
        CustomHint = BalloonHint
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        object groupSalvarEm: TGroupBox
          AlignWithMargins = True
          Left = 3
          Top = 174
          Width = 164
          Height = 45
          CustomHint = BalloonHint
          Align = alTop
          TabOrder = 1
          object labelSavarEm: TLabel
            AlignWithMargins = True
            Left = 8
            Top = 5
            Width = 52
            Height = 15
            Margins.Left = 6
            Margins.Top = 0
            Margins.Right = 6
            Margins.Bottom = 0
            CustomHint = BalloonHint
            Caption = 'Salvar em'
            Font.Charset = ANSI_CHARSET
            Font.Color = 4144959
            Font.Height = -12
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
          end
          object dbcheckGMAX: TDBCheckBox
            AlignWithMargins = True
            Left = 8
            Top = 19
            Width = 148
            Height = 17
            Margins.Left = 6
            Margins.Top = 2
            Margins.Right = 6
            Margins.Bottom = 1
            CustomHint = BalloonHint
            TabStop = False
            Align = alTop
            Caption = 'GMax'
            Font.Charset = ANSI_CHARSET
            Font.Color = 4144959
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
            ValueChecked = 'S'
            ValueUnchecked = 'N'
          end
        end
        object groupRelacao: TGroupBox
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 164
          Height = 165
          CustomHint = BalloonHint
          Align = alTop
          Font.Charset = ANSI_CHARSET
          Font.Color = 4144959
          Font.Height = -11
          Font.Name = 'Segoe UI'
          Font.Style = [fsBold]
          ParentFont = False
          TabOrder = 0
          object labelRelacionamento: TLabel
            AlignWithMargins = True
            Left = 8
            Top = 5
            Width = 86
            Height = 15
            Margins.Left = 6
            Margins.Top = 0
            Margins.Right = 6
            Margins.Bottom = 0
            CustomHint = BalloonHint
            Caption = 'Relacionamento'
            Font.Charset = ANSI_CHARSET
            Font.Color = 4144959
            Font.Height = -12
            Font.Name = 'Segoe UI Semibold'
            Font.Style = []
            ParentFont = False
          end
          object dbcheckEMPRESA_GRUPO: TDBCheckBox
            AlignWithMargins = True
            Left = 8
            Top = 47
            Width = 148
            Height = 17
            Margins.Left = 6
            Margins.Top = 1
            Margins.Right = 6
            Margins.Bottom = 1
            CustomHint = BalloonHint
            TabStop = False
            Align = alTop
            Caption = '0.Empresa do Grupo'
            Font.Charset = ANSI_CHARSET
            Font.Color = 4144959
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
            ValueChecked = 'S'
            ValueUnchecked = 'N'
          end
          object dbcheckCLIENTE: TDBCheckBox
            AlignWithMargins = True
            Left = 8
            Top = 66
            Width = 148
            Height = 17
            Margins.Left = 6
            Margins.Top = 1
            Margins.Right = 6
            Margins.Bottom = 1
            CustomHint = BalloonHint
            TabStop = False
            Align = alTop
            Caption = '1.Cliente'
            Font.Charset = ANSI_CHARSET
            Font.Color = 4144959
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
            ValueChecked = 'S'
            ValueUnchecked = 'N'
          end
          object dbcheckFORNECEDOR: TDBCheckBox
            AlignWithMargins = True
            Left = 8
            Top = 85
            Width = 148
            Height = 17
            Margins.Left = 6
            Margins.Top = 1
            Margins.Right = 6
            Margins.Bottom = 1
            CustomHint = BalloonHint
            TabStop = False
            Align = alTop
            Caption = '2.Fornecedor'
            Font.Charset = ANSI_CHARSET
            Font.Color = 4144959
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 3
            ValueChecked = 'S'
            ValueUnchecked = 'N'
          end
          object dbcheckTRANSPORTADORA: TDBCheckBox
            AlignWithMargins = True
            Left = 8
            Top = 104
            Width = 148
            Height = 17
            Margins.Left = 6
            Margins.Top = 1
            Margins.Right = 6
            Margins.Bottom = 1
            CustomHint = BalloonHint
            TabStop = False
            Align = alTop
            Caption = '3.Transportadora'
            Font.Charset = ANSI_CHARSET
            Font.Color = 4144959
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
            ValueChecked = 'S'
            ValueUnchecked = 'N'
          end
          object dbcheckREPRESENTANTE: TDBCheckBox
            AlignWithMargins = True
            Left = 8
            Top = 123
            Width = 148
            Height = 17
            Margins.Left = 6
            Margins.Top = 1
            Margins.Right = 6
            Margins.Bottom = 1
            CustomHint = BalloonHint
            TabStop = False
            Align = alTop
            Caption = '4.Representante'
            Font.Charset = ANSI_CHARSET
            Font.Color = 4144959
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
            ValueChecked = 'S'
            ValueUnchecked = 'N'
          end
          object dbcheckCOLABORADOR: TDBCheckBox
            AlignWithMargins = True
            Left = 8
            Top = 142
            Width = 148
            Height = 17
            Margins.Left = 6
            Margins.Top = 1
            Margins.Right = 6
            Margins.Bottom = 1
            CustomHint = BalloonHint
            TabStop = False
            Align = alTop
            Caption = '5.Colaborador'
            Font.Charset = ANSI_CHARSET
            Font.Color = 4144959
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 6
            ValueChecked = 'S'
            ValueUnchecked = 'N'
          end
          object dbcomboNATUREZA_RELACAO: TDBComboBox
            AlignWithMargins = True
            Left = 8
            Top = 20
            Width = 148
            Height = 23
            Margins.Left = 6
            Margins.Top = 5
            Margins.Right = 6
            CustomHint = BalloonHint
            Style = csDropDownList
            Align = alTop
            Font.Charset = ANSI_CHARSET
            Font.Color = 4144959
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            Items.Strings = (
              '0.Empresa do Grupo'
              '1.Cliente'
              '2.Fornecedor'
              '3.Transportadora'
              '4.Representante'
              '5.Colaborador')
            ParentFont = False
            TabOrder = 0
            TabStop = False
          end
        end
      end
      object groupCadastro: TGroupBox
        AlignWithMargins = True
        Left = 173
        Top = 3
        Width = 1160
        Height = 413
        CustomHint = BalloonHint
        Align = alClient
        TabOrder = 1
        object panelCadLine01: TPanel
          Left = 665
          Top = 0
          Width = 1
          Height = 411
          CustomHint = BalloonHint
          BevelOuter = bvNone
          Color = 15132390
          ParentBackground = False
          TabOrder = 1
        end
        object panelCadDados: TPanel
          Left = 0
          Top = 0
          Width = 665
          Height = 408
          CustomHint = BalloonHint
          BevelOuter = bvNone
          TabOrder = 0
          object labelTipo: TLabel
            Left = 10
            Top = 5
            Width = 23
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Tipo'
          end
          object labelCNPJ: TLabel
            Left = 135
            Top = 5
            Width = 27
            Height = 15
            CustomHint = BalloonHint
            Caption = 'CNPJ'
          end
          object labelIE: TLabel
            Left = 285
            Top = 5
            Width = 9
            Height = 15
            CustomHint = BalloonHint
            Caption = 'IE'
          end
          object labelDataFundacao: TLabel
            Left = 410
            Top = 5
            Width = 77
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Data funda'#231#227'o'
          end
          object labelEnquadramento: TLabel
            Left = 535
            Top = 5
            Width = 85
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Enquadramento'
          end
          object labelRazaoSocial: TLabel
            Left = 10
            Top = 45
            Width = 64
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Raz'#227'o social'
          end
          object labelFantasia: TLabel
            Left = 410
            Top = 45
            Width = 77
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Nome fantazia'
          end
          object labelEndereco: TLabel
            Left = 10
            Top = 85
            Width = 49
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Endere'#231'o'
          end
          object labelNumero: TLabel
            Left = 410
            Top = 85
            Width = 44
            Height = 15
            CustomHint = BalloonHint
            Caption = 'N'#250'mero'
          end
          object labelComplemento: TLabel
            Left = 490
            Top = 85
            Width = 77
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Complemento'
          end
          object labelBairro: TLabel
            Left = 10
            Top = 125
            Width = 31
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Bairro'
          end
          object labelCidade: TLabel
            Left = 265
            Top = 125
            Width = 37
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Cidade'
          end
          object labelCEP: TLabel
            Left = 555
            Top = 125
            Width = 21
            Height = 15
            CustomHint = BalloonHint
            Caption = 'CEP'
          end
          object labelEstado: TLabel
            Left = 10
            Top = 165
            Width = 35
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Estado'
          end
          object labelPais: TLabel
            Left = 410
            Top = 165
            Width = 21
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Pa'#237's'
          end
          object labelTelefone: TLabel
            Left = 10
            Top = 205
            Width = 44
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Telefone'
          end
          object labelEmail: TLabel
            Left = 10
            Top = 245
            Width = 34
            Height = 15
            CustomHint = BalloonHint
            Caption = 'E-mail'
          end
          object labelRepresentante: TLabel
            Left = 265
            Top = 245
            Width = 75
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Representante'
          end
          object labelComissao: TLabel
            Left = 585
            Top = 245
            Width = 50
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Comis. %'
          end
          object dbcomboTIPO_PESSOA: TDBComboBox
            Left = 10
            Top = 20
            Width = 120
            Height = 23
            CustomHint = BalloonHint
            Style = csDropDownList
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 4143160
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 0
          end
          object dbeditCNPJ_CPF: TDBEdit
            Left = 135
            Top = 20
            Width = 120
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 1
          end
          object dbeditIE_RG: TDBEdit
            Left = 285
            Top = 20
            Width = 120
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 3
          end
          object buttoonConsultaCNPJ: TBitBtn
            Left = 255
            Top = 19
            Width = 25
            Height = 25
            Hint = '|Consulta CNPJ.ws|0'
            CustomHint = BalloonHint
            Glyph.Data = {
              36030000424D3603000000000000360000002800000010000000100000000100
              18000000000000030000C30E0000C30E00000000000000000000FFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEDEFEC939D8C66745C5D6C535D6C535D
              6C535D6C535D6C535D6C53616F577F8B77D0D4CDFFFFFFFFFFFFFFFFFFE6E9E5
              68765F5D6C535D6C535D6C535D6C535D6C535D6C535D6C535D6C535D6C535D6C
              535D6C53D0D4CDFFFFFFFFFFFF909B8A5D6C535D6C535D6C535D6C53606F56C9
              CEC6C9CEC6606F565D6C535D6C535D6C535D6C537F8B77FFFFFFFFFFFF65735C
              5D6C535D6C535D6C53606F56CCD0C8FFFFFFFFFFFFCCD0C8606F565D6C535D6C
              535D6C5365735BFFFFFFFFFFFF6A78605D6C535D6C535D6C539BA495FFFFFFFF
              FFFFFFFFFFFFFFFF9BA4945D6C535D6C535D6C537C8874FFFFFFFFFFFF949E8D
              5D6C535D6C535D6C535D6C535D6C53FFFFFFFFFFFF5D6C535D6C535D6C535D6C
              535E6D54CCD0C8FFFFFFFFFFFFE7EAE66A78615D6C535D6C535D6C535D6C53FF
              FFFFFFFFFF5D6C535D6C535D6C5373806BCBD0C8FFFFFFFFFFFFFFFFFFFFFFFF
              E8EAE78D97865D6C535D6C535D6C53D8DBD5D8DBD55D6C535D6C535D6C53C5CA
              C1FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF8F9F86977605D6C535D6C535D
              6C535D6C535D6C535D6C5367755EF5F6F4FFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFCDD1CA606F565D6C535D6C535D6C535D6C53606E56CACFC6FFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFDCDFDA8C97856A
              786065735B8B9684DBDED9FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
              FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
            TabOrder = 2
          end
          object dbeditDATA_FUNDACAO: TJvDBDateEdit
            Left = 410
            Top = 20
            Width = 121
            Height = 23
            CustomHint = BalloonHint
            CheckOnExit = True
            ShowButton = False
            ShowNullDate = False
            Weekends = [Mon]
            TabOrder = 4
          end
          object dbcomboENQUADRA_TRIBUTARIO: TDBComboBox
            Left = 535
            Top = 20
            Width = 120
            Height = 23
            CustomHint = BalloonHint
            Style = csDropDownList
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 4143160
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
          end
          object dbeditRAZAO_SOCIAL: TDBEdit
            Left = 10
            Top = 60
            Width = 395
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 6
          end
          object dbeditFANTASIA: TDBEdit
            Left = 410
            Top = 60
            Width = 245
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 7
          end
          object dbeditEND_PRINC_LOGRADOURO: TDBEdit
            Left = 10
            Top = 100
            Width = 395
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 8
          end
          object dbeditEND_PRINC_NUMERO: TDBEdit
            Left = 410
            Top = 100
            Width = 75
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 9
          end
          object dbeditEND_PRINC_COMPLEMENTO: TDBEdit
            Left = 490
            Top = 100
            Width = 165
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 10
          end
          object dbeditEND_PRINC_BAIRRO: TDBEdit
            Left = 10
            Top = 140
            Width = 250
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 11
          end
          object dbeditEND_PRINC_CIDADE_IBGE: TDBEdit
            Left = 265
            Top = 140
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 12
          end
          object dbeditEND_PRINC_CIDADE: TDBEdit
            Left = 315
            Top = 140
            Width = 235
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 13883855
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 6122579
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 13
          end
          object dbeditEND_PRINC_CEP: TDBEdit
            Left = 555
            Top = 140
            Width = 100
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 14
          end
          object dbeditEND_PRINC_ESTADO_SIGLA: TDBEdit
            Left = 10
            Top = 180
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 15
          end
          object dbeditEND_PRINC_ESTADO: TDBEdit
            Left = 60
            Top = 180
            Width = 345
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 13883855
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 6122579
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 16
          end
          object dbeditEND_PRINC_PAIS_ID: TDBEdit
            Left = 410
            Top = 180
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 17
          end
          object dbeditEND_PRINC_PAIS: TDBEdit
            Left = 460
            Top = 180
            Width = 195
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 13883855
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 6122579
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 18
          end
          object dbeditTELEFONE_1: TDBEdit
            Left = 10
            Top = 220
            Width = 110
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 19
          end
          object dbeditTELEFONE_2: TDBEdit
            Left = 120
            Top = 220
            Width = 110
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 20
          end
          object dbeditTELEFONE_3: TDBEdit
            Left = 230
            Top = 220
            Width = 110
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 21
          end
          object dbeditTELEFONE_4: TDBEdit
            Left = 340
            Top = 220
            Width = 110
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 22
          end
          object dbeditEMAIL: TDBEdit
            Left = 10
            Top = 260
            Width = 250
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 23
          end
          object dbeditID_REPRESENTANTE: TDBEdit
            Left = 265
            Top = 260
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 24
          end
          object dbeditCOMISSAO: TDBEdit
            Left = 585
            Top = 260
            Width = 70
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 26
          end
          object editRepresentante: TEdit
            Left = 315
            Top = 260
            Width = 270
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 13883855
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 6122579
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 25
          end
          object groupEndCobranca: TGroupBox
            Left = 10
            Top = 289
            Width = 645
            Height = 108
            CustomHint = BalloonHint
            Caption = '  Endere'#231'o de cobran'#231'a  '
            TabOrder = 27
            object labelECobEndereco: TLabel
              Left = 10
              Top = 15
              Width = 49
              Height = 15
              CustomHint = BalloonHint
              Caption = 'Endere'#231'o'
            end
            object labelECobCidade: TLabel
              Left = 245
              Top = 55
              Width = 37
              Height = 15
              CustomHint = BalloonHint
              Caption = 'Cidade'
            end
            object labelECobCEP: TLabel
              Left = 535
              Top = 55
              Width = 21
              Height = 15
              CustomHint = BalloonHint
              Caption = 'CEP'
            end
            object labelECobNumero: TLabel
              Left = 390
              Top = 15
              Width = 44
              Height = 15
              CustomHint = BalloonHint
              Caption = 'N'#250'mero'
            end
            object labelECobComplemento: TLabel
              Left = 470
              Top = 15
              Width = 77
              Height = 15
              CustomHint = BalloonHint
              Caption = 'Complemento'
            end
            object labelECobBairro: TLabel
              Left = 10
              Top = 55
              Width = 31
              Height = 15
              CustomHint = BalloonHint
              Caption = 'Bairro'
            end
            object dbeditEND_COBRA_LOGRADOURO: TDBEdit
              Left = 10
              Top = 30
              Width = 375
              Height = 23
              CustomHint = BalloonHint
              CharCase = ecUpperCase
              TabOrder = 0
            end
            object dbeditEND_COBRA_CIDADE_IBGE: TDBEdit
              Left = 245
              Top = 70
              Width = 50
              Height = 23
              CustomHint = BalloonHint
              CharCase = ecUpperCase
              TabOrder = 4
            end
            object dbeditEND_COBRA_CIDADE: TDBEdit
              Left = 295
              Top = 70
              Width = 235
              Height = 23
              CustomHint = BalloonHint
              TabStop = False
              CharCase = ecUpperCase
              Color = 13883855
              Font.Charset = DEFAULT_CHARSET
              Font.Color = 6122579
              Font.Height = -12
              Font.Name = 'Segoe UI'
              Font.Style = []
              ParentFont = False
              TabOrder = 5
            end
            object dbeditEND_COBRA_CEP: TDBEdit
              Left = 535
              Top = 70
              Width = 100
              Height = 23
              CustomHint = BalloonHint
              CharCase = ecUpperCase
              TabOrder = 6
            end
            object dbeditEND_COBRA_NUMERO: TDBEdit
              Left = 390
              Top = 30
              Width = 75
              Height = 23
              CustomHint = BalloonHint
              CharCase = ecUpperCase
              TabOrder = 1
            end
            object dbeditEND_COBRA_COMPLEMENTO: TDBEdit
              Left = 470
              Top = 30
              Width = 165
              Height = 23
              CustomHint = BalloonHint
              CharCase = ecUpperCase
              TabOrder = 2
            end
            object dbeditEND_COBRA_BAIRRO: TDBEdit
              Left = 10
              Top = 70
              Width = 230
              Height = 23
              CustomHint = BalloonHint
              CharCase = ecUpperCase
              TabOrder = 3
            end
          end
        end
        object panelCadComp: TPanel
          Left = 666
          Top = 0
          Width = 494
          Height = 408
          CustomHint = BalloonHint
          BevelOuter = bvNone
          TabOrder = 2
          object labelTransportador: TLabel
            Left = 10
            Top = 5
            Width = 79
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Transportadora'
          end
          object labelCobranca: TLabel
            Left = 10
            Top = 45
            Width = 51
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Cobran'#231'a'
          end
          object labelCondicaoPagamento: TLabel
            Left = 10
            Top = 85
            Width = 131
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Condi'#231#227'o de pagamento'
          end
          object labelTipoFrete: TLabel
            Left = 290
            Top = 5
            Width = 66
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Tipo de frete'
          end
          object labelTipoCobranca: TLabel
            Left = 290
            Top = 45
            Width = 91
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Tipo de cobran'#231'a'
          end
          object labelMercado: TLabel
            Left = 10
            Top = 124
            Width = 47
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Mercado'
          end
          object labelPaisGrade: TLabel
            Left = 10
            Top = 165
            Width = 54
            Height = 15
            CustomHint = BalloonHint
            Caption = 'P'#225'is grade'
          end
          object labelContaCPA: TLabel
            Left = 10
            Top = 205
            Width = 137
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Conta CPA (fornecedores)'
          end
          object labelNivelFLX: TLabel
            Left = 10
            Top = 245
            Width = 120
            Height = 15
            CustomHint = BalloonHint
            Caption = 'N'#237'vel do fluxo de caixa'
          end
          object labelContaFLX: TLabel
            Left = 10
            Top = 285
            Width = 125
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Conta do fluxo de caixa'
          end
          object dbeditID_TRANSPORTADORA: TDBEdit
            Left = 10
            Top = 20
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 0
          end
          object editTransportadora: TEdit
            Left = 60
            Top = 20
            Width = 230
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 13883855
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 6122579
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 1
          end
          object dbeditID_COBRANCA: TDBEdit
            Left = 10
            Top = 60
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 3
          end
          object dbeditID_COND_PGTO: TDBEdit
            Left = 10
            Top = 100
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 6
          end
          object editCondPagto: TEdit
            Left = 60
            Top = 100
            Width = 350
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 13883855
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 6122579
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 7
          end
          object dbcomboTIPO_FRETE: TDBComboBox
            Left = 290
            Top = 20
            Width = 120
            Height = 23
            CustomHint = BalloonHint
            Style = csDropDownList
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 4143160
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 2
          end
          object dbcomboTIPO_COBRANCA: TDBComboBox
            Left = 290
            Top = 60
            Width = 120
            Height = 23
            CustomHint = BalloonHint
            Style = csDropDownList
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 4143160
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 5
          end
          object dbeditID_MERCADO: TDBEdit
            Left = 10
            Top = 139
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 8
          end
          object dbeditID_PAIS_GRADE: TDBEdit
            Left = 10
            Top = 180
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 10
          end
          object dbeditID_CONTA_CPA: TDBEdit
            Left = 10
            Top = 220
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 12
          end
          object dbeditID_NIVEL_FLX: TDBEdit
            Left = 10
            Top = 260
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 14
          end
          object dbeditID_CONTA_FLX: TDBEdit
            Left = 10
            Top = 300
            Width = 70
            Height = 23
            CustomHint = BalloonHint
            CharCase = ecUpperCase
            TabOrder = 16
          end
          object dbeditCOBRANCA_DESCRICAO: TDBEdit
            Left = 60
            Top = 60
            Width = 230
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 13883855
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 6122579
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 4
          end
          object dbeditMERCADO: TDBEdit
            Left = 60
            Top = 139
            Width = 350
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 13883855
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 6122579
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 9
          end
          object dbeditPAIS_GRADE: TDBEdit
            Left = 60
            Top = 180
            Width = 350
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 13883855
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 6122579
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 11
          end
          object dbeditCONTA_CPA: TDBEdit
            Left = 60
            Top = 220
            Width = 350
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 13883855
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 6122579
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 13
          end
          object dbeditNIVEL_FLX: TDBEdit
            Left = 60
            Top = 260
            Width = 350
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 13883855
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 6122579
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 15
          end
          object dbeditCONTA_FLX: TDBEdit
            Left = 80
            Top = 300
            Width = 330
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            CharCase = ecUpperCase
            Color = 13883855
            Font.Charset = DEFAULT_CHARSET
            Font.Color = 6122579
            Font.Height = -12
            Font.Name = 'Segoe UI'
            Font.Style = []
            ParentFont = False
            TabOrder = 17
          end
        end
      end
    end
    object sheetContato: TTabSheet
      CustomHint = BalloonHint
      Caption = '&2.Contatos'
      ImageIndex = 1
    end
  end
  inherited ImageHint: TImageList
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
  inherited datasourceDB: TDataSource
    AutoEdit = False
  end
end
