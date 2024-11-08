inherited ViewCadTabCidade: TViewCadTabCidade
  Caption = '[1.2.5] Cidade'
  ClientHeight = 342
  ClientWidth = 819
  ExplicitWidth = 835
  ExplicitHeight = 381
  TextHeight = 15
  inherited panelToolBarFundo: TPanel
    Width = 819
    ExplicitWidth = 819
    inherited panelTb: TPanel
      Width = 817
      ExplicitWidth = 817
      inherited panelTbHelp: TPanel
        Left = 717
        ExplicitLeft = 717
      end
    end
  end
  inherited panelControleFundo: TPanel
    Top = 293
    Width = 819
    ExplicitTop = 293
    ExplicitWidth = 819
    inherited panelCtrl: TPanel
      Width = 817
      ExplicitWidth = 817
    end
  end
  inherited panelLine02: TPanel
    Top = 270
    Width = 819
    ExplicitTop = 270
    ExplicitWidth = 819
  end
  inherited panelbarCadastro: TPanel
    Top = 274
    Width = 819
    ExplicitTop = 274
    ExplicitWidth = 819
    inherited labelStbarCadastro: TLabel
      Width = 819
    end
  end
  inherited pageCadastro: TPageControl
    Width = 813
    Height = 221
    ActivePage = tabCadastro
    ExplicitWidth = 813
    ExplicitHeight = 221
    object tabCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '1.Cadastro'
      object groupCadastro: TGroupBox
        AlignWithMargins = True
        Left = 3
        Top = 3
        Width = 799
        Height = 185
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
        object labelID_ESTADO: TLabel
          Left = 10
          Top = 50
          Width = 35
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Estado'
        end
        object labelID_MICROREGIAO: TLabel
          Left = 10
          Top = 90
          Width = 64
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Microregi'#227'o'
        end
        object labelNOME_COMPLETO: TLabel
          Left = 10
          Top = 130
          Width = 89
          Height = 15
          CustomHint = BalloonHint
          Caption = 'Nome Completo'
        end
        object dbeditNOME: TDBEdit
          Left = 10
          Top = 25
          Width = 300
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 0
        end
        object dbeditID_ESTADO: TDBEdit
          Left = 10
          Top = 65
          Width = 50
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 1
        end
        object dbeditID_MICRORREGIAO: TDBEdit
          Left = 10
          Top = 105
          Width = 50
          Height = 23
          CustomHint = BalloonHint
          TabOrder = 2
        end
        object dbeditNOME_COMPLETO: TDBEdit
          Left = 10
          Top = 145
          Width = 300
          Height = 23
          CustomHint = BalloonHint
          Color = 16765610
          TabOrder = 3
        end
        object editESTADO: TEdit
          Left = 60
          Top = 65
          Width = 250
          Height = 23
          CustomHint = BalloonHint
          TabStop = False
          Color = 16766122
          ReadOnly = True
          TabOrder = 4
          Visible = False
        end
        object editMICROREGIAO: TEdit
          Left = 60
          Top = 105
          Width = 250
          Height = 23
          CustomHint = BalloonHint
          TabStop = False
          Color = 16766378
          ReadOnly = True
          TabOrder = 5
          Visible = False
        end
      end
    end
  end
end
