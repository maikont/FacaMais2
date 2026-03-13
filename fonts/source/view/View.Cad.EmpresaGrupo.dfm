inherited ViewCadEmpresaGrupo: TViewCadEmpresaGrupo
  Caption = 'Grupo Empresarial'
  ClientHeight = 226
  Position = poDesigned
  ExplicitHeight = 265
  TextHeight = 15
  inherited panelToolBarFundo: TPanel
    ExplicitWidth = 1344
    inherited panelTb: TPanel
      ExplicitWidth = 1342
      inherited panelTbHelp: TPanel
        ExplicitLeft = 1242
        inherited panelLegenda: TPanel
          inherited labelAcao: TLabel
            Width = 66
            Height = 17
          end
        end
      end
    end
  end
  inherited panelControleFundo: TPanel
    Top = 177
    ExplicitTop = 177
    ExplicitWidth = 1344
    inherited panelCtrl: TPanel
      ExplicitWidth = 1342
    end
  end
  inherited panelLine02: TPanel
    Top = 173
    ExplicitTop = 173
    ExplicitWidth = 1344
  end
  inherited panelbarCadastro: TPanel
    Top = 151
    ExplicitTop = 151
    ExplicitWidth = 1344
    inherited labelStbarCadastro: TLabel
      Width = 1344
      Height = 19
    end
  end
  inherited pageCadastro: TPageControl
    Height = 105
    ActivePage = tabCadastro
    ExplicitWidth = 1338
    ExplicitHeight = 105
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      object groupCadastro1: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 1324
        Height = 69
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
        object dbeditNOME: TDBEdit
          Left = 10
          Top = 25
          Width = 400
          Height = 23
          CustomHint = BalloonHint
          CharCase = ecUpperCase
          TabOrder = 0
        end
      end
    end
  end
end
