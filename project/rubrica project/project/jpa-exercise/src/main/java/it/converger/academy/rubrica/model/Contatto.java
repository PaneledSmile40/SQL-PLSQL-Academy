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
import jakarta.persistence.JoinTable;
import jakarta.persistence.ManyToMany;
import jakarta.persistence.ManyToOne;
import jakarta.persistence.SequenceGenerator;
import jakarta.persistence.Table;

@Entity
@Table(name = "CONTATTO")
public class Contatto {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "contatto_seq_gen")
    @SequenceGenerator(name = "contatto_seq_gen", sequenceName = "SEQ_CONTATTO_ID", allocationSize = 1)
    @Column(name = "ID")
    private Long id;

    @ManyToOne(fetch = FetchType.LAZY)
    @JoinColumn(name = "rubrica_id", nullable = false)
    private Rubrica rubrica;

    @Column(name = "NOME", nullable = false, length = 255)
    private String nome;

    @Column(name = "COGNOME", length = 100)
    private String cognome;

    @Column(name = "NUMERO_FISSO", length = 20)
    private String telFisso;

    @Column(name = "NUMERO_CELL", length = 20)
    private String telMobile;

    @Column(name = "EMAIL", length = 255)
    private String email;

    @ManyToMany
    @JoinTable(name = "CONTATTO_GRUPPO", joinColumns = @JoinColumn(name = "contatto_id"), inverseJoinColumns = @JoinColumn(name = "gruppo_id"))
    private Set<Gruppo> gruppi = new HashSet<>();

    public Contatto() {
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

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getCognome() {
        return cognome;
    }

    public void setCognome(String cognome) {
        this.cognome = cognome;
    }

    public String getTelFisso() {
        return telFisso;
    }

    public void setTelFisso(String telFisso) {
        this.telFisso = telFisso;
    }

    public String getTelMobile() {
        return telMobile;
    }

    public void setTelMobile(String telMobile) {
        this.telMobile = telMobile;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public Set<Gruppo> getGruppi() {
        return gruppi;
    }

    public void setGruppi(Set<Gruppo> gruppi) {
        this.gruppi = gruppi;
    }
}