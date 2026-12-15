using Avalonia.Controls;
using Avalonia.Interactivity;

namespace AvaloniaApplication1.AllWindows
{
    public partial class MessageBoxWindow : Window
    {
        public MessageBoxWindow()
        {
            InitializeComponent();
        }

        public MessageBoxWindow(string message) : this()
        {
            MessageText.Text = message;
        }

        private void OkButton_OnClick(object? sender, RoutedEventArgs e)
        {
            this.Close();
        }
    }
}