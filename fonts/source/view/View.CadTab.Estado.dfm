inherited ViewCadTabEstado: TViewCadTabEstado
  Caption = '[1.4] Estado'
  ClientHeight = 301
  ExplicitHeight = 340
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
    Top = 252
    TabOrder = 4
    ExplicitTop = 252
    ExplicitWidth = 1344
    inherited panelCtrl: TPanel
      ExplicitWidth = 1342
    end
  end
  inherited panelLine02: TPanel
    Top = 229
    TabOrder = 2
    ExplicitTop = 229
    ExplicitWidth = 1344
  end
  inherited panelbarCadastro: TPanel
    Top = 233
    ExplicitTop = 233
    ExplicitWidth = 1344
    inherited labelStbarCadastro: TLabel
      Width = 1344
      Height = 19
    end
  end
  inherited pageCadastro: TPageControl
    Height = 180
    ActivePage = tabCadastro
    TabOrder = 1
    ExplicitWidth = 1338
    ExplicitHeight = 180
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      object groupCadastro: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 1324
        Height = 144
        CustomHint = BalloonHint
        Align = alClient
        TabOrder = 0
        object labelNOME: TLabel
          Left = 10
          Top = 10
          Width = 33
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Nome'
        end
        object labelSIGLA: TLabel
          Left = 315
          Top = 10
          Width = 25
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Sigla'
        end
        object labelRegiao: TLabel
          Left = 10
          Top = 90
          Width = 36
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Regi'#227'o'
        end
        object labelPAIS: TLabel
          Left = 10
          Top = 50
          Width = 21
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Pa'#237's'
        end
        object dbeditNOME: TDBEdit
          Left = 10
          Top = 25
          Width = 300
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 0
        end
        object dbeditSIGLA: TDBEdit
          Left = 316
          Top = 25
          Width = 121
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 1
        end
        object dbeditID_PAIS: TDBEdit
          Left = 10
          Top = 65
          Width = 50
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 2
          OnEnter = editIdEnter
          OnExit = editIdExit
          OnKeyDown = editIdKeyDown
        end
        object editPAIS: TEdit
          Left = 60
          Top = 65
          Width = 250
          Height = 23
          CustomHint = BalloonHint
          TabStop = False
          Color = 16766378
          ReadOnly = True
          TabOrder = 3
        end
        object dbeditID_REGIAO: TDBEdit
          Left = 10
          Top = 105
          Width = 50
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 4
          OnEnter = editIdEnter
          OnExit = editIdExit
          OnKeyDown = editIdKeyDown
        end
        object editREGIAO: TEdit
          Left = 60
          Top = 105
          Width = 250
          Height = 23
          CustomHint = BalloonHint
          TabStop = False
          Color = 16766378
          ReadOnly = True
          TabOrder = 5
        end
      end
    end
    object tabICMS: TTabSheet
      CustomHint = BalloonHint
      Caption = '2.ICMS'
      ImageIndex = 1
      object groupICMS: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 1324
        Height = 144
        CustomHint = BalloonHint
        Align = alClient
        TabOrder = 0
        object panelICMSControles: TPanel
          Left = 2
          Top = 17
          Width = 327
          Height = 125
          CustomHint = BalloonHint
          Align = alLeft
          BevelOuter = bvNone
          TabOrder = 0
          object labelID_DESTINO: TLabel
            Left = 10
            Top = 30
            Width = 57
            Height = 15
            CustomHint = BalloonHint
            Caption = 'UF Destino'
          end
          object labelALIQUOTA: TLabel
            Left = 10
            Top = 70
            Width = 45
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Al'#237'quota'
          end
          object labelALIQUOTA_ISENTO: TLabel
            Left = 91
            Top = 70
            Width = 100
            Height = 15
            CustomHint = BalloonHint
            Caption = 'Al'#237'quota p/ isentos'
          end
          object buttonICMSIncluir: TBitBtn
            Left = 10
            Top = 0
            Width = 75
            Height = 25
            CustomHint = BalloonHint
            Caption = 'I&ncluir'
            TabOrder = 0
          end
          object buttonICMSExcluir: TBitBtn
            Left = 236
            Top = 0
            Width = 75
            Height = 25
            CustomHint = BalloonHint
            Caption = 'E&xcluir'
            TabOrder = 3
          end
          object buttonICMSAlterar: TBitBtn
            Left = 84
            Top = 0
            Width = 75
            Height = 25
            CustomHint = BalloonHint
            Caption = 'A&lterar'
            TabOrder = 1
          end
          object buttonICMSDesfazer: TBitBtn
            Left = 158
            Top = 0
            Width = 75
            Height = 25
            CustomHint = BalloonHint
            Caption = 'Des&fazer'
            TabOrder = 2
          end
          object dbeditID_DESTINO: TDBEdit
            Left = 10
            Top = 45
            Width = 50
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 4
          end
          object editDESTINO: TEdit
            Left = 59
            Top = 45
            Width = 248
            Height = 23
            CustomHint = BalloonHint
            TabStop = False
            Color = 16766378
            ReadOnly = True
            TabOrder = 5
          end
          object dbeditALIQUOTA: TDBEdit
            Left = 10
            Top = 85
            Width = 75
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 6
          end
          object dbeditALIQUOTA_ISENTO: TDBEdit
            Left = 91
            Top = 85
            Width = 75
            Height = 23
            CustomHint = BalloonHint
            TabOrder = 7
          end
        end
        object dbgridICMS: TDBGrid
          Left = 329
          Top = 17
          Width = 993
          Height = 125
          CustomHint = BalloonHint
          Align = alClient
          TabOrder = 1
          TitleFont.Charset = DEFAULT_CHARSET
          TitleFont.Color = 4143160
          TitleFont.Height = -12
          TitleFont.Name = 'Segoe UI'
          TitleFont.Style = []
        end
      end
    end
  end
  inherited menuRecursos: TPopupMenu
    object menuRecIncluirICMSLote: TMenuItem
      Caption = 'Incluir Estados ICMS'
      OnClick = menuRecIncluirICMSLoteClick
    end
  end
end
