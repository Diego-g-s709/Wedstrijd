namespace ITC2Wedstrijd.Views;

public partial class TeamsApiPage : ContentPage
{
    public TeamsApiPage(TeamsApiViewModel vm)
    {
        InitializeComponent();
        BindingContext = vm;
    }
}