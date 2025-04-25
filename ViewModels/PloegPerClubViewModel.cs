using System.Collections.Generic;
using ITC2Wedstrijd.Models;
using ITC2Wedstrijd.Data;

namespace ITC2Wedstrijd.ViewModels
{
    public class PloegPerClubViewModel
    {
        public List<ClubMetPloeg> Clubs { get; set; }

        private readonly IClubRepository _clubRepository;

        public PloegPerClubViewModel(IClubRepository clubRepository)
        {
            _clubRepository = clubRepository;
            Clubs = _clubRepository.ClubMetPloegOphalen().ToList();
        }
    }
}