program Barbershop;

uses
  Vcl.Forms,
  Main in 'Main.pas' {frmLogin},
  Admin in 'Admin.pas' {frmadm},
  Client in 'Client.pas' {frmclnt},
  Appointment in 'Appointment.pas' {frmapp},
  Stock in 'Stock.pas' {frmStock},
  HairStyles in 'HairStyles.pas' {frmHair},
  CheckOut in 'CheckOut.pas' {frmCheckout},
  ManageApp in 'ManageApp.pas' {frmMapp};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmLogin, frmLogin);
  Application.CreateForm(Tfrmadm, frmadm);
  Application.CreateForm(Tfrmclnt, frmclnt);
  Application.CreateForm(Tfrmapp, frmapp);
  Application.CreateForm(TfrmStock, frmStock);
  Application.CreateForm(TfrmHair, frmHair);
  Application.CreateForm(TfrmCheckout, frmCheckout);
  Application.CreateForm(TfrmMapp, frmMapp);
  Application.Run;
end.
