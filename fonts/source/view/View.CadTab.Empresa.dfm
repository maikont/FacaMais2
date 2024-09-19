inherited ViewCadTabEmpresa: TViewCadTabEmpresa
  Caption = '[1.2.2] Empresa'
  TextHeight = 15
  inherited panelLine01: TPanel
    ExplicitTop = 43
  end
  inherited panelToolBarFundo: TPanel
    inherited panelTb: TPanel
      ExplicitHeight = 38
      inherited panelTbHelp: TPanel
        TabOrder = 0
        ExplicitHeight = 38
        inherited labelAcao: TLabel
          Left = 3
          Width = 66
          Height = 10
        end
      end
      inherited editCadCodigo: TEdit
        TabOrder = 3
      end
    end
  end
  inherited panelControleFundo: TPanel
    TabOrder = 4
  end
  inherited panelLine02: TPanel
    TabOrder = 3
  end
  inherited panelCadastro: TPanel
    ParentBackground = False
    ParentColor = True
    TabOrder = 2
    ExplicitTop = 47
    ExplicitHeight = 308
    object pageEmpresa: TPageControl
      Left = 0
      Top = 0
      Width = 986
      Height = 308
      CustomHint = BalloonHint
      ActivePage = tabCadastro
      Align = alClient
      TabOrder = 0
      object tabCadastro: TTabSheet
        CustomHint = BalloonHint
        Caption = '1.Cadastro'
        object labelID_EMPRESA_GRUPO: TLabel
          Left = 7
          Top = 5
          Width = 97
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Grupo Empresarial'
        end
        object labelNOME: TLabel
          Left = 7
          Top = 45
          Width = 65
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Raz'#227'o Social'
        end
        object labelFANTASIA: TLabel
          Left = 429
          Top = 45
          Width = 43
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Fantasia'
        end
        object labelSIGLA: TLabel
          Left = 735
          Top = 45
          Width = 25
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Sigla'
        end
        object labelCNPJ: TLabel
          Left = 264
          Top = 5
          Width = 27
          Height = 15
          CustomHint = BalloonHint
          Caption = 'CNPJ'
        end
        object labelIE: TLabel
          Left = 429
          Top = 5
          Width = 71
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Insc. Estadual'
        end
        object labelID_ENQUADRAMENTO: TLabel
          Left = 641
          Top = 5
          Width = 85
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Enquadramento'
        end
        object labelDATA_FUNDACAO: TLabel
          Left = 555
          Top = 5
          Width = 79
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Data Funda'#231#227'o'
        end
        object labelLOOGRADOURO: TLabel
          Left = 113
          Top = 85
          Width = 49
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Endere'#231'o'
        end
        object labelNUMERO: TLabel
          Left = 429
          Top = 85
          Width = 44
          Height = 15
          CustomHint = BalloonHint
          Caption = 'N'#250'mero'
        end
        object labelCOMPLEMENTO: TLabel
          Left = 505
          Top = 85
          Width = 77
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Complemento'
        end
        object labelBAIRRO: TLabel
          Left = 661
          Top = 85
          Width = 31
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Bairro'
        end
        object labelCEP: TLabel
          Left = 7
          Top = 85
          Width = 21
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Cep'
        end
        object labelID_CIDADE: TLabel
          Left = 7
          Top = 125
          Width = 37
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Cidade'
        end
        object labelID_ESTADO: TLabel
          Left = 296
          Top = 125
          Width = 35
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Estado'
        end
        object labelID_PAIS: TLabel
          Left = 585
          Top = 125
          Width = 21
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Pa'#237's'
        end
        object dbtextTEL1_ROT: TDBText
          Left = 7
          Top = 165
          Width = 120
          Height = 17
          CustomHint = BalloonHint
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4143160
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object dbtextTEL2_ROT: TDBText
          Left = 133
          Top = 165
          Width = 120
          Height = 17
          CustomHint = BalloonHint
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4143160
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object dbtextTEL3_ROT: TDBText
          Left = 259
          Top = 165
          Width = 120
          Height = 17
          CustomHint = BalloonHint
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4143160
          Font.Height = -12
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
        end
        object labelEMAIL: TLabel
          Left = 385
          Top = 165
          Width = 34
          Height = 15
          CustomHint = BalloonHint
          Caption = 'E-mail'
        end
        object labelEMAIL_NFE: TLabel
          Left = 7
          Top = 205
          Width = 113
          Height = 15
          CustomHint = BalloonHint
          Caption = 'E-mail NF-e (receber)'
        end
        object labelEMAIL_PED: TLabel
          Left = 385
          Top = 205
          Width = 124
          Height = 15
          CustomHint = BalloonHint
          Caption = 'E-mail Pedido (receber)'
        end
        object dbeditNOME: TDBEdit
          Left = 7
          Top = 60
          Width = 417
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 8
        end
        object dbeditID_EMPRESA_GRUPO: TDBEdit
          Left = 7
          Top = 20
          Width = 50
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 0
        end
        object dbcheckboxINATIVO: TDBCheckBox
          Left = 792
          Top = 23
          Width = 97
          Height = 17
          CustomHint = BalloonHint
          Caption = 'Inativo'
          TabOrder = 7
        end
        object editEMPRESA_GRUPO: TEdit
          Left = 58
          Top = 20
          Width = 200
          Height = 23
          CustomHint = BalloonHint
          TabStop = False
          Color = 16766122
          TabOrder = 1
        end
        object dbeditCNPJ: TDBEdit
          Left = 264
          Top = 20
          Width = 130
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 2
        end
        object dbeditIE: TDBEdit
          Left = 429
          Top = 20
          Width = 120
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 4
        end
        object dbeditDATA_FUNDACAO: TJvDBDateEdit
          Left = 555
          Top = 20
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
          Left = 641
          Top = 20
          Width = 145
          Height = 23
          CustomHint = BalloonHint
          Style = csDropDownList
          TabOrder = 6
        end
        object dbeditFANTASIA: TDBEdit
          Left = 429
          Top = 60
          Width = 300
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 9
        end
        object DBEdit1: TDBEdit
          Left = 735
          Top = 60
          Width = 51
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 10
        end
        object dbeditLOGRADOURO: TDBEdit
          Left = 113
          Top = 100
          Width = 310
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 12
        end
        object dbeditNUMERO: TDBEdit
          Left = 429
          Top = 100
          Width = 70
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 13
        end
        object dbeditCOMPLEMENTO: TDBEdit
          Left = 505
          Top = 100
          Width = 150
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 14
        end
        object dbeditBAIRRO: TDBEdit
          Left = 661
          Top = 100
          Width = 125
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 15
        end
        object buttonConsultaCNPJ: TBitBtn
          Left = 394
          Top = 19
          Width = 25
          Height = 25
          CustomHint = BalloonHint
          TabOrder = 3
        end
        object dbeditCEP: TDBEdit
          Left = 7
          Top = 100
          Width = 100
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 11
        end
        object dbeditID_CIDADE: TDBEdit
          Left = 7
          Top = 140
          Width = 50
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 16
        end
        object editCIDADE: TEdit
          Left = 58
          Top = 140
          Width = 232
          Height = 23
          CustomHint = BalloonHint
          TabStop = False
          Color = 16766378
          TabOrder = 17
        end
        object dbeditID_ESTADO: TDBEdit
          Left = 296
          Top = 140
          Width = 50
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 18
        end
        object editESTADO: TEdit
          Left = 347
          Top = 140
          Width = 232
          Height = 23
          CustomHint = BalloonHint
          TabStop = False
          Color = 16766378
          TabOrder = 19
        end
        object dbeditID_PAIS: TDBEdit
          Left = 585
          Top = 140
          Width = 50
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 20
        end
        object editPAIS: TEdit
          Left = 636
          Top = 140
          Width = 150
          Height = 23
          CustomHint = BalloonHint
          TabStop = False
          Color = 16766378
          TabOrder = 21
        end
        object dbeditTEL1_NUM: TDBEdit
          Left = 7
          Top = 180
          Width = 120
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 22
        end
        object dbeditTEL2_NUM: TDBEdit
          Left = 133
          Top = 180
          Width = 120
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 23
        end
        object dbeditTEL3_NUM: TDBEdit
          Left = 259
          Top = 180
          Width = 120
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 24
        end
        object dbeditEMAIL: TDBEdit
          Left = 385
          Top = 180
          Width = 401
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 25
        end
        object dbeditEMAIL_NFE: TDBEdit
          Left = 7
          Top = 220
          Width = 372
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 26
        end
        object dbeditEMAIL_PED: TDBEdit
          Left = 385
          Top = 220
          Width = 401
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 27
        end
      end
      object tabOpcoes: TTabSheet
        CustomHint = BalloonHint
        Caption = '2.Op'#231#245'es'
        ImageIndex = 1
        object groupOpcoesOrcamento: TGroupBox
          AlignWithMargins = True
          Left = 3
          Top = 3
          Width = 972
          Height = 206
          CustomHint = BalloonHint
          Align = alTop
          Caption = '  Op'#231#245'es do Or'#231'amento  '
          TabOrder = 0
          object labelORCAMENTO_PASTA: TLabel
            Left = 16
            Top = 15
            Width = 174
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Pasta de or'#231'amentos (salvar em:)'
          end
          object labelORCAMENTO_FORMATO_NOME: TLabel
            Left = 527
            Top = 15
            Width = 122
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Formato nome arquivo'
          end
          object labelORCAMENTO_OBSER: TLabel
            Left = 16
            Top = 87
            Width = 145
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Observa'#231#245'es do or'#231'amento'
          end
          object dbeditORCAMENTO_PASTA: TDBEdit
            Left = 16
            Top = 30
            Width = 500
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 0
          end
          object DBMemo1: TDBMemo
            Left = 16
            Top = 102
            Width = 185
            Height = 65
            CustomHint = BalloonHint
            TabOrder = 1
          end
        end
      end
    end
  end
end
