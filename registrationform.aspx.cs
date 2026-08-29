using System;
using System.Web.UI;

namespace PRACTICAL_4_registration_form
{
    public partial class registrationform : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            Page.UnobtrusiveValidationMode =
                System.Web.UI.UnobtrusiveValidationMode.None;
        }

        protected void register_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                message.Text = "Registration Successful!";
            }
        }

        protected void reset_Click(object sender, EventArgs e)
        {
            name.Text = "";
            enroll.Text = "";
            gr.Text = "";
            age.Text = "";
            email.Text = "";
            phone.Text = "";
            date.Text = "";
            college.Text = "";
            pass.Text = "";
            cpass.Text = "";
            comments.Text = "";

            male.Checked = false;
            female.Checked = false;
            other.Checked = false;

            paper.Checked = false;
            poster.Checked = false;
            coding.Checked = false;
            quiz.Checked = false;

            online.Checked = false;
            offline.Checked = false;

            branch.SelectedIndex = 0;

            message.Text = "";
        }
    }
}