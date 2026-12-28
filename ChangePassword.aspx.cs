using System;
using ShahzadChakkiApp.BLL;
using ShahzadChakkiApp.Code;
using ShahzadChakkiApp.Entities;

namespace ShahzadChakkiApp
{
    /// <summary>
    /// Any logged-in user changes their own password.
    /// </summary>
    public partial class ChangePassword : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            pnlDefaultNote.Visible = SessionValidator.UsesDefaultPassword(CurrentUserId);
            if (!IsPostBack && Request.QueryString["changed"] == "1")
                ShowAlert("Your password has been changed successfully.", AlertType.Success);
            if (!IsPostBack) txtCurrent.Focus();
        }

        protected void btnChange_Click(object sender, EventArgs e)
        {
            Page.Validate("Pwd");
            if (!Page.IsValid) return;

            try
            {
                var service = new UserService();
                service.ChangeOwnPassword(CurrentUserId, txtCurrent.Text, txtNew.Text, txtConfirm.Text, ClientIp);

                // Re-issue this browser's login ticket with the new security stamp (other sessions end)
                User me = service.GetById(CurrentUserId);
                SessionValidator.Invalidate(CurrentUserId);
                SessionValidator.SetUsesDefaultPassword(me.UserID, false);
                UserContext.SignIn(me, Context);
                SafeRedirect("~/ChangePassword.aspx?changed=1");
            }
            catch (BusinessValidationException ex)
            {
                ShowAlert(ex.Message, AlertType.Warning);
            }
            catch (Exception ex)
            {
                HandleUnexpectedError(ex, "Your password could not be changed. Please try again.");
            }
        }
    }
}
