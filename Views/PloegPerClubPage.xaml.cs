namespace ITC2Wedstrijd.Views;

public partial class PloegPerClubPage : ContentPage
{
    public PloegPerClubPage(BaseViewModel vm)
    {
        InitializeComponent();
        BindingContext = vm;
    }
}