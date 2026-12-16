FROM golang:1.26

WORKDIR /go/src/github.com/DSiSc/justitia
COPY . .

RUN go mod tidy
RUN make fetch-deps
RUN make install

EXPOSE 47768
EXPOSE 47780
EXPOSE 6060

CMD ["justitia"]
