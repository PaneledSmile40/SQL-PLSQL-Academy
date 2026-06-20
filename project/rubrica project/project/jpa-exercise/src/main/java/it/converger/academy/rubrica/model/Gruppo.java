package it.converger.academy.rubrica.model;

import java.util.HashSet;
import java.util.Set;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.FetchType;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.JoinColumn;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.SequenceGenerator;
import jakarta.persistence.Table;

@Entity
@Table(name = "GRUPPO")
public class Gruppo {
    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "gruppo_seq_gen")
    @SequenceGenerator(name = "gruppo_seq_gen", sequenceName = "SEQ_GRUPPO_ID", allocationSize = 1)
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "rubrica_id", nullable = false)
    private Rubrica rubrica;

    @Column(name = "NOME_GRUPPO", nullable = false, length = 255)
    private String nomeGruppo;

    @ManyToMany(mappedBy = "gruppi")
    private Set<Contatto> contatti = new HashSet<>();

    public Gruppo() {
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public Rubrica getRubrica() {
        return rubrica;
    }

    public void setRubrica(Rubrica rubrica) {
        this.rubrica = rubrica;
    }

    public String getNomeGruppo() {
        return nomeGruppo;
    }

    public void setNomeGruppo(String nomeGruppo) {
        this.nomeGruppo = nomeGruppo;
    }

    public Set<Contatto> getContatti() {
        return contatti;
    }

    public void setContatti(Set<Contatto> contatti) {
        this.contatti = contatti;
    }

}