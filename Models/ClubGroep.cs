using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace ITC2Wedstrijd.Models
{
    public class ClubGroep : ObservableCollection<Ploeg>
    {
        public string ClubNaam { get; }

        public ClubGroep(string clubNaam, IEnumerable<Ploeg> ploegen) : base(ploegen)
        {
            ClubNaam = clubNaam;
        }
    }
}