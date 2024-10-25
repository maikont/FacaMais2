inherited ViewCadCadPessoa: TViewCadCadPessoa
  Caption = '[1.1.1] Pessoa'
  ClientHeight = 582
  ClientWidth = 1344
  OnResize = FormResize
  ExplicitWidth = 1360
  ExplicitHeight = 621
  TextHeight = 15
  inherited panelToolBarFundo: TPanel
    Width = 1344
    ExplicitWidth = 1344
    inherited panelTb: TPanel
      Width = 1342
      ExplicitWidth = 1342
      inherited panelTbHelp: TPanel
        Left = 1242
        ExplicitLeft = 1242
      end
    end
  end
  object pagePessoa: TPageControl [1]
    AlignWithMargins = True
    Left = 0
    Top = 43
    Width = 1344
    Height = 464
    Margins.Left = 0
    Margins.Right = 0
    Margins.Bottom = 0
    CustomHint = BalloonHint
    ActivePage = sheetCadastro
    Align = alLeft
    TabOrder = 5
    ExplicitTop = 148
    ExplicitHeight = 359
    object sheetCadastro: TTabSheet
      CustomHint = BalloonHint
      Caption = '&1.Cadastro'
      object panelCadCntrl: TPanel
        Left = 0
        Top = 0
        Width = 170
        Height = 434
        CustomHint = BalloonHint
        Align = alLeft
        BevelOuter = bvNone
        TabOrder = 0
        ExplicitHeight = 329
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
    end
    object sheetContato: TTabSheet
      CustomHint = BalloonHint
      Caption = '&2.Contatos'
      ImageIndex = 1
    end
  end
  inherited panelControleFundo: TPanel
    Top = 533
    Width = 1344
    ExplicitTop = 533
    ExplicitWidth = 1344
    inherited panelCtrl: TPanel
      Width = 1342
      ExplicitWidth = 1342
    end
  end
  inherited panelLine02: TPanel
    Top = 529
    Width = 1344
    ExplicitTop = 529
    ExplicitWidth = 1344
  end
  inherited panelbarCadastro: TPanel
    Top = 507
    Width = 1344
    inherited labelStbarCadastro: TLabel
      Width = 1344
    end
  end
  inherited pageCadastro: TPageControl
    Left = 1347
    Width = 0
    Height = 461
  end
  inherited datasourceDB: TDataSource
    AutoEdit = False
  end
end
