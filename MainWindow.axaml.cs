using Avalonia.Controls;
using Avalonia.Interactivity;
using AvaloniaApplication1.Views.AllUserControl;

namespace AvaloniaApplication1
{
    public partial class MainWindow : Window
    {
        public MainWindow()
        {
            InitializeComponent();
            App.MainWindow = this;
            MainContentControl.Content = new AuthUC(); 
        }

        // Обновление навигации в зависимости от роли
        public void UpdateNavByRole()
        {
            // Заказы видят только Админ (1) и Менеджер (2)
            bool canSeeOrders = App.CurrentUserRoleId == 1 || App.CurrentUserRoleId == 2;
            OrdersBtn.IsVisible = canSeeOrders;
        }

        private void ProductsBtn_OnClick(object? sender, RoutedEventArgs e)
        {
            MainContentControl.Content = new MainUC();
        }

        private void OrdersBtn_OnClick(object? sender, RoutedEventArgs e)
        {
            MainContentControl.Content = new OrdersUC();
        }

        private void LogoutBtn_OnClick(object? sender, RoutedEventArgs e)
        {
            App.CurrentUserRoleId = -1; 
            TopNavPanel.IsVisible = false; 
            MainContentControl.Content = new AuthUC();
        }
    }
}