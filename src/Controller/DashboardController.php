<?php

namespace App\Controller;

use App\Repository\AdherentRepository;
use App\Repository\EntrainementRepository;
use App\Repository\EquipeRepository;
use App\Repository\CotisationRepository;
use Symfony\Bundle\FrameworkBundle\Controller\AbstractController;
use Symfony\Component\HttpFoundation\Request;
use Symfony\Component\HttpFoundation\Response;
use Symfony\Component\Routing\Attribute\Route;

class DashboardController extends AbstractController
{
    #[Route('/', name: 'home')]
public function home(): Response
{
    return $this->redirectToRoute('app_home');
}

    #[Route('/dashboard', name: 'app_dashboard')]
    public function index(
        AdherentRepository $adherentRepo,
        EntrainementRepository $entrainementRepo,
        EquipeRepository $equipeRepo,
        CotisationRepository $cotisationRepo
    ): Response
    {
        return $this->render('dashboard/index.html.twig', [
            'adherentCount' => $adherentRepo->count([]),
            'entrainementCount'   => $entrainementRepo->count([]),
            'equipeCount'       => $equipeRepo->count([]),
            'cotisationCount' => $cotisationRepo->count([])
        ]);
    }
}
