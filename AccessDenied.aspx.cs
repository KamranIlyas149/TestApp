using System;
using ShahzadChakkiApp.BLL;
using ShahzadChakkiApp.Code;
using ShahzadChakkiApp.Entities;

namespace ShahzadChakkiApp
{
    public partial class AccessDenied : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Response.StatusCode = 403;
            Response.TrySkipIisCustomErrors = true;

            if (!IsPostBack)
            {
                string page = Request.QueryString["page"];
                if (!string.IsNullOrEmpty(page) && page.Length > 200) page = page.Substring(0, 200);
                new AuditService().Log(CurrentUserId > 0 ? (int?)CurrentUserId : null,
                    AuditActions.AccessDenied, null, null,
                    "Unauthorized access attempt to: " + (page ?? "(unknown)"), ClientIp);
            }
        }
    }
}
