inherited ViewCadTabCondPagamento: TViewCadTabCondPagamento
  Caption = '[1.2.8].Condi'#231#227'o de pagamento'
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
    ExplicitTop = 533
    ExplicitWidth = 1344
    inherited panelCtrl: TPanel
      ExplicitWidth = 1342
    end
  end
  inherited panelLine02: TPanel
    ExplicitTop = 510
    ExplicitWidth = 1344
  end
  inherited panelbarCadastro: TPanel
    ExplicitTop = 514
    ExplicitWidth = 1344
    inherited labelStbarCadastro: TLabel
      Width = 1344
      Height = 19
    end
  end
  inherited pageCadastro: TPageControl
    ActivePage = tabCadastro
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
        DefaultHeaderFont = False
        HeaderFont.Charset = DEFAULT_CHARSET
        HeaderFont.Color = 4143160
        HeaderFont.Height = -12
        HeaderFont.Name = 'Segoe UI'
        HeaderFont.Style = [fsBold]
        TabOrder = 0
        object panelCadastroA: TPanel
          Left = 2
          Top = 17
          Width = 500
          Height = 406
          CustomHint = BalloonHint
          Align = alLeft
          BevelOuter = bvNone
          Constraints.MaxHeight = 406
          TabOrder = 0
          object panelCadastroA1: TPanel
            Left = 0
            Top = 0
            Width = 500
            Height = 48
            CustomHint = BalloonHint
            Align = alTop
            BevelOuter = bvNone
            TabOrder = 0
            object labelDescricao: TLabel
              Left = 10
              Top = 0
              Width = 51
              Height = 15
              CustomHint = BalloonHint
              Caption = 'Descri'#231#227'o'
            end
            object dbeditNOME: TDBEdit
              Left = 10
              Top = 16
              Width = 325
              Height = 23
              CustomHint = BalloonHint
              TabOrder = 0
            end
            object dbcheckboxCOMPRA: TDBCheckBox
              Left = 345
              Top = 8
              Width = 154
              Height = 17
              CustomHint = BalloonHint
              Caption = 'Habilitado para compras'
              TabOrder = 1
            end
          end
          object groupParcelas: TGroupBox
            AlignWithMargins = True
            Left = 3
            Top = 51
            Width = 494
            Height = 352
            CustomHint = BalloonHint
            Align = alClient
            Caption = '  Parcelas  '
            DefaultHeaderFont = False
            HeaderFont.Charset = DEFAULT_CHARSET
            HeaderFont.Color = 4143160
            HeaderFont.Height = -12
            HeaderFont.Name = 'Segoe UI'
            HeaderFont.Style = [fsBold]
            TabOrder = 1
            object panelParcelasA: TPanel
              Left = 2
              Top = 17
              Width = 490
              Height = 48
              CustomHint = BalloonHint
              Align = alTop
              BevelOuter = bvNone
              TabOrder = 0
              object labelDias: TLabel
                Left = 10
                Top = 0
                Width = 22
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Dias'
              end
              object labelPercentual: TLabel
                Left = 90
                Top = 0
                Width = 56
                Height = 15
                CustomHint = BalloonHint
                Caption = 'Percentual'
              end
              object dbeditDIAS: TDBEdit
                Left = 10
                Top = 15
                Width = 75
                Height = 23
                CustomHint = BalloonHint
                TabOrder = 0
              end
              object dbeditPERCENTUAL: TDBEdit
                Left = 90
                Top = 15
                Width = 75
                Height = 23
                CustomHint = BalloonHint
                TabOrder = 1
              end
              object buttonDiasAdd: TBitBtn
                Left = 165
                Top = 14
                Width = 25
                Height = 25
                Hint = '||Pesquisar|0'
                CustomHint = BalloonHint
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000C20E0000C20E00000000000000000000FFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFEFCF9C99326D9B264FFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9F4E8C0
                  8000CB962CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFF9F4E8C08000CB962CFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9F4E8C0
                  8000CB962CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFF9F4E8C08000CB962CFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9F4E8C0
                  8000CB962CFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFF9F4E8C08000CB962CFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFD0A041C48811C48811C48811C48811C48811C4870FC0
                  8000C18103C48811C48811C48811C48811C48811C48811D1A143D3A74EC48811
                  C48811C48811C48811C48811C48810C08000C18103C48811C48811C48811C488
                  11C48811C48811D0A041FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFAF4E9C0
                  8000CC972FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFAF4E9C08000CC972FFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9F4E8C0
                  8000CC972FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFF9F3E7C08000CC972FFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF9F3E6C0
                  8000CC972FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFF9F2E5C08000CC972FFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFEFDFBCB
                  972ED9B265FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
                TabOrder = 2
              end
              object buttonDiasDel: TBitBtn
                Left = 190
                Top = 14
                Width = 25
                Height = 25
                Hint = '||Buscar pr'#243'ximo c'#243'digo|0'
                CustomHint = BalloonHint
                Glyph.Data = {
                  36030000424D3603000000000000360000002800000010000000100000000100
                  18000000000000030000C20E0000C20E00000000000000000000FFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFD2A347C48811C48811C48811C48811C48811C48811C4
                  8811C48811C48811C48811C48811C48811C48811C48811D1A143D1A346C48811
                  C48811C48811C48811C48811C48811C48811C48811C48811C48811C48811C488
                  11C48811C48811D0A041FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF
                  FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF}
                TabOrder = 3
              end
            end
            object dbgridParcelas: TDBGrid
              AlignWithMargins = True
              Left = 5
              Top = 68
              Width = 484
              Height = 279
              CustomHint = BalloonHint
              Align = alClient
              DataSource = datasourceDBdias
              TabOrder = 1
              TitleFont.Charset = DEFAULT_CHARSET
              TitleFont.Color = 4143160
              TitleFont.Height = -12
              TitleFont.Name = 'Segoe UI'
              TitleFont.Style = []
            end
          end
        end
        object dbcheckboxVENDA: TDBCheckBox
          Left = 347
          Top = 41
          Width = 154
          Height = 17
          CustomHint = BalloonHint
          Caption = 'Habilidato para vendas'
          TabOrder = 1
        end
      end
    end
  end
  object datasourceDBdias: TDataSource
    Left = 321
    Top = 157
  end
end
