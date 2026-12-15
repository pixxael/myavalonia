using Avalonia.Controls;
using Avalonia.Interactivity;
using AvaloniaApplication1.Models;
using System.Linq;

namespace AvaloniaApplication1.Views.AllUserControl
{
    public partial class AuthUC : UserControl
    {
        public AuthUC()
        {
            InitializeComponent();
        }

        private void LoginButton_OnClick(object? sender, RoutedEventArgs e)
        {
            var user = Context.Connect.Users.FirstOrDefault(u => u.Login == LoginTextBox.Text);

            if (user != null)
            {
                // Сохраняем роль (1 - Админ, 2 - Менеджер, 3 - Пользователь)
                App.CurrentUserRoleId = (int)user.RoleId;

                if (App.MainWindow != null)
                {
                    App.MainWindow.TopNavPanel.IsVisible = true;
                    App.MainWindow.UpdateNavByRole();
                    App.MainWindow.MainContentControl.Content = new MainUC();
                }
            }
            else
            {
                var msgBox = new AllWindows.MessageBoxWindow("Пользователь с таким логином не найден!");
                if (App.MainWindow != null) msgBox.ShowDialog(App.MainWindow);
            }
        }

        private void GuestLoginButton_OnClick(object? sender, RoutedEventArgs e)
        {
            // Гость — роль 0
            App.CurrentUserRoleId = 0;

            if (App.MainWindow != null)
            {
                App.MainWindow.TopNavPanel.IsVisible = true;
                App.MainWindow.UpdateNavByRole();
                App.MainWindow.MainContentControl.Content = new MainUC();
            }
        }
    }
}