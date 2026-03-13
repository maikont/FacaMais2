inherited ViewTabPais: TViewTabPais
  Caption = 'Pa'#237's'
  TextHeight = 15
  inherited panelToolBarFundo: TPanel
    ExplicitWidth = 1344
    inherited panelTb: TPanel
      ExplicitWidth = 1342
      inherited panelTbHelp: TPanel
        TabOrder = 0
        ExplicitLeft = 1242
      end
      inherited buttonOpen: TBitBtn
        TabOrder = 2
      end
      inherited editCadCodigo: TEdit
        TabOrder = 1
      end
      inherited buttonGerarId: TBitBtn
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
    TabOrder = 4
    ExplicitTop = 533
    ExplicitWidth = 1344
    inherited panelCtrl: TPanel
      ExplicitWidth = 1342
    end
  end
  inherited panelLine02: TPanel
    TabOrder = 2
    ExplicitTop = 510
    ExplicitWidth = 1344
  end
  inherited panelbarCadastro: TPanel
    ExplicitTop = 514
    ExplicitWidth = 1344
  end
  inherited pageCadastro: TPageControl
    ActivePage = tabCadastro
    TabOrder = 1
    ExplicitWidth = 1338
    ExplicitHeight = 461
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      object groupCadastro: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 1324
        Height = 425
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
        object labelABREVIACAO: TLabel
          Left = 10
          Top = 50
          Width = 59
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Abrevia'#231#227'o'
        end
        object labelSIGLA: TLabel
          Left = 112
          Top = 50
          Width = 25
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Sigla'
        end
        object labelCOD_SISCOMEX: TLabel
          Left = 214
          Top = 50
          Width = 78
          Height = 15
          CustomHint = BalloonHint
          Caption = 'C'#243'd. Siscomex'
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
          Left = 112
          Top = 65
          Width = 96
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 2
        end
        object dbeditABREVIACAO: TDBEdit
          Left = 10
          Top = 65
          Width = 96
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 1
        end
        object dbeditCOD_SISCOMEX: TDBEdit
          Left = 214
          Top = 65
          Width = 96
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 3
        end
      end
    end
  end
end
