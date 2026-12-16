package db

type Repo interface {
	DbrClose() error
	DbwClose() error
}
