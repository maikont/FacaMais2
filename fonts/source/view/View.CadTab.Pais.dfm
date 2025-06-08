inherited ViewCadTabPais: TViewCadTabPais
  Caption = '[1.3] Pa'#237's'
  TextHeight = 15
  inherited panelToolBarFundo: TPanel
    inherited panelTb: TPanel
      inherited panelTbHelp: TPanel
        TabOrder = 0
        inherited panelLegenda: TPanel
          inherited labelAcao: TLabel
            Width = 66
            Height = 17
          end
        end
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
  end
  inherited panelLine02: TPanel
    TabOrder = 2
  end
  inherited panelbarCadastro: TPanel
    inherited labelStbarCadastro: TLabel
      Width = 784
      Height = 19
    end
  end
  inherited pageCadastro: TPageControl
    ActivePage = tabCadastro
    TabOrder = 1
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      object groupCadastro: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 764
        Height = 104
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
