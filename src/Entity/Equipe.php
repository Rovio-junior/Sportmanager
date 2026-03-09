<?php

namespace App\Entity;

use App\Repository\EquipeRepository;
use Doctrine\Common\Collections\ArrayCollection;
use Doctrine\Common\Collections\Collection;
use Doctrine\ORM\Mapping as ORM;

#[ORM\Entity(repositoryClass: EquipeRepository::class)]
class Equipe
{
    #[ORM\Id]
    #[ORM\GeneratedValue]
    #[ORM\Column]
    private ?int $id = null;

    #[ORM\Column(length: 100)]
    private ?string $nom = null;

    #[ORM\Column(length: 100)]
    private ?string $categorie = null;

    #[ORM\ManyToOne(inversedBy: 'equipes')]
    private ?User $coach = null;

    /**
     * @var Collection<int, Entrainement>
     */
    #[ORM\OneToMany(targetEntity: Entrainement::class, mappedBy: 'equipe')]
    private Collection $no;

    public function __construct()
    {
        $this->no = new ArrayCollection();
    }

    public function getId(): ?int
    {
        return $this->id;
    }

    public function getNom(): ?string
    {
        return $this->nom;
    }

    public function setNom(string $nom): static
    {
        $this->nom = $nom;

        return $this;
    }

    public function getCategorie(): ?string
    {
        return $this->categorie;
    }

    public function setCategorie(string $categorie): static
    {
        $this->categorie = $categorie;

        return $this;
    }

    public function getCoach(): ?User
    {
        return $this->coach;
    }

    public function setCoach(?User $coach): static
    {
        $this->coach = $coach;

        return $this;
    }

    /**
     * @return Collection<int, Entrainement>
     */
    public function getNo(): Collection
    {
        return $this->no;
    }

    public function addNo(Entrainement $no): static
    {
        if (!$this->no->contains($no)) {
            $this->no->add($no);
            $no->setEquipe($this);
        }

        return $this;
    }

    public function removeNo(Entrainement $no): static
    {
        if ($this->no->removeElement($no)) {
            // set the owning side to null (unless already changed)
            if ($no->getEquipe() === $this) {
                $no->setEquipe(null);
            }
        }

        return $this;
    }
}
