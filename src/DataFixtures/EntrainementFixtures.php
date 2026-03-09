<?php

namespace App\DataFixtures;

use App\Entity\Entrainement;
use App\Entity\Equipe;
use App\Entity\User;
use Doctrine\Bundle\FixturesBundle\Fixture;
use Doctrine\Persistence\ObjectManager;
use Faker\Factory;

class EntrainementFixtures extends Fixture
{
    public function load(ObjectManager $manager): void
    {
        $faker = Factory::create();
        $coaches = $manager->getRepository(User::class)->findAll();
        $equipes = [];
        for ($i = 0; $i < 5; $i++) { 
            $equipe = new Equipe();
            $equipe->setNom($faker->company())  
                   ->setCategorie($faker->randomElement(['U12', 'U14', 'U16', 'U18', 'senior']))
                   ->setCoach($faker->optional()->randomElement($coaches)); 

            $manager->persist($equipe);
            $equipes[] = $equipe;
        }

        foreach ($equipes as $equipe) {
            $nbEntrainements = $faker->numberBetween(3, 8); 
            for ($j = 0; $j < $nbEntrainements; $j++) {
                $entrainement = new Entrainement();
                $entrainement->setDate($faker->dateTimeBetween('-1 year', '+1 year'));

                $time = $faker->dateTimeBetween('08:00', '20:00');
                $entrainement->setHeure(\DateTime::createFromFormat('H:i:s', $time->format('H:i:s')));

                $entrainement->setLieu($faker->city())
                             ->setEquipe($equipe);

                $manager->persist($entrainement);
            }
        }

        $manager->flush();
    }
}
