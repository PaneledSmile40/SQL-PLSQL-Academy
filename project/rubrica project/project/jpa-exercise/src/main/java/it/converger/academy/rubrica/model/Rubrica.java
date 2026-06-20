package it.converger.academy.rubrica.model;

import java.time.LocalDate;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.SequenceGenerator;
import jakarta.persistence.Table;

@Entity
@Table(name = "RUBRICA")
public class Rubrica {

    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "rubrica_seq_gen")
    @SequenceGenerator(name = "rubrica_seq_gen", sequenceName = "SEQ_RUBRICA_ID", allocationSize = 1)
    @Column(name = "ID")
    private Long id;

    @Column(name = "DATA_ULTIMA_MODIFICA", nullable = false)
    private LocalDate lastUpdate;

    public Rubrica() {

    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public LocalDate getLastUpdate() {
        return lastUpdate;
    }

    public void setLastUpdate(LocalDate lastUpdate) {
        this.lastUpdate = lastUpdate;
    }

}
