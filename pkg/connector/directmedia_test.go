package connector

import (
	"fmt"
	"testing"
	"time"
)

// The parser rejects timestamps that have passed or are over a year ahead, so
// the input has to be relative to the current time.
func TestParseAttachmentExpiryParam(t *testing.T) {
	want := time.Now().Add(24 * time.Hour).Truncate(time.Second)

	got := parseAttachmentExpiryParam(fmt.Sprintf("%08x", want.Unix()))

	if !got.Equal(want) {
		t.Fatalf("unexpected parsed expiry: got %s, want %s", got, want)
	}
	if expired := parseAttachmentExpiryParam("69be6214"); !expired.IsZero() {
		t.Fatalf("expired timestamp was accepted: %s", expired)
	}
}
