Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798396454;
	b=aLRHavIljkVbJXanLq9Q2mzElvTUdFG/E0P8cZ7WpsPMyf4PhqzNfi3ewxZZWTWfOR4S
	 H5LQDuN8Y53HS0KIx6a2jWbDDlpdpBpP48ZP5p1sxKZz4GmxTsr3OYrIYZqMVX9JLRxKx
	 Hv0AQfq2++WMq0H+cmXCgROPtyUo6rtr3p2OTir4p1jpoxUHjE+9VqsRuqFJmD987Q2fE
	 ALTjJJAINi69uOMMzMld/Dua769iAklfpNC+cJLty0OWwrHNiC776wW+SNH/QShHcF1vi
	 elZC7i+Kon55C86nnBM9C1VEff6oEQAD0eBqftA6rd2IQ5QTmNlqXvz7BA4f0aseGjg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798396454;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 X-Google-Nh-Sender:Date:X-Gm-Features:Message-ID:Subject:To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ldZci/7/TYDWi71YvIoMU6c9b3X3LwC/AGhWdxEWWNM=;
	b=he/tFz+d562r49vg/OSl3leEPKp+Pyl1ZfhA64/iLEecySeFNigM9IiZWOljqqYsXJpX
	 7V431fzETx8CmDwo1GOWMpzMxZ17tgx0NXJKkr95GoJdHdSKh8EjqDycaR5sGHEcgYNTl
	 Bg56EYc7ayrRs9OP362D0TCISv9pYqLCM6teqEEKeaDbI41+tELULAodNmHs1kaCXG4hW
	 ZRkcdyqWYf8vka2NR2CjsypkJe8tKRN3sYe8JTI6GNH/Tet6Df+cWdXLvSuuHG6/oeimo
	 jQCbYEKWu56lyJvy5Q0TIWSr9FVcGgLfBAarpcV1trMzQ6bOYSNYmYE/1TbDSIveatA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QlQqUxe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 479CE606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 18:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 479CE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0QlQqUxe
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-68264140deeso116301d50.3
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 10:34:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798396453; cv=none;
        d=google.com; s=arc-20260327;
        b=TmluDPIdfnhpNNp/eav+OEarbDTCsA6BwgWrCySaMKDp2DBQiyFVgwLey7b5mNDwMH
         X4WWttrhfv1EArb1RfZPgcWKAVQ/y6s3Ew/vlQqtAkbPyns8jfVwgkPnaJLT7FWMHEwH
         omqOWl+F5gpaiCish/78pmsmviF/+YeFerOgvZYYtK6Ul8kJdiRiBne4b2VtT3Vs7FRm
         G1bdtkERyXJng0K5aQgRYFZIKyDhisYTzypIE2rNNby0VcggDzNveWO5LmUFJ+nKYHVS
         DzCvwp2o+pV1nxkxU8S1psJoOBHDPztO56NC4gkOFFnucRJR3h25JWY+StmsHqxIJTDW
         acnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=ldZci/7/TYDWi71YvIoMU6c9b3X3LwC/AGhWdxEWWNM=;
        fh=IOI3BSFtc4S+mY5yRaEOyEQVEbaexZFmwOG7FNW1hpE=;
        b=qtTZn2SqsDHXFaPLtC0iqSf68P84AVM5WVpx16bOJqIgZdBIqfPcSIOpIbPfTvrEDk
         wTX7EKnZ8RnbbyoWwhyc/1EmPeUJ8Or6NJNJe5kmFA4LnNXdCUrhF3H2CYiQeEN7pRqv
         AWSNgTGPzs4ANB1d0nEPTzuQHVIGJ5Ime57hOOqPD4l+9FEZIwctcEM/Zwth3PFFHfTb
         NE3uH3ecQewmEaCn+XoajLWPBAI8Fu1pkixMZt93BDw/qD7tdO686HcGJ5LX6vMmuCg9
         AX+SX4hnSImYPZm1mKpEUJ0PAKLh5mbyaDRkMIQj0x5+AdXqc1d4X/OBGS6Syl24Mowi
         sj3A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798396453; x=1799001253; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ldZci/7/TYDWi71YvIoMU6c9b3X3LwC/AGhWdxEWWNM=;
        b=0QlQqUxej6H61MUyT/IeDydCItRxuwDFyKeX2L3TT9wFwU20eeJcaiCZUKj3x3it3z
         Gckj4cIEA8knWksTYONP2qOrkX+R0UU3nVG+4ml4x3EjjdDhZOypqXwxk4YG3qZ6sgIe
         v2M+OxMJKegMMNB9Zoy7+5wx523FlQYJF+AJYkOpKdEHf6Va5y3/9rvyuYT7htCCA5Er
         lfKcg4rgRhzK4gyxDMK0YumPg/N7l3h3/lGoBg0PUwL6SQF1NoTYNgwNC5bLy8R3sKQ2
         Uw+xrYimvr/7wubaQoVbN8RGY8y1yBa6e+d0BCy3oIo1DVyZiZbgfGTnTCRgu0jswPmC
         /CpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798396453; x=1799001253;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ldZci/7/TYDWi71YvIoMU6c9b3X3LwC/AGhWdxEWWNM=;
        b=14HB9Fj2Nu7CNmr2gTWHy3bUgHIVATU+gjVwqTa7skadW98xotz+zl/TTdZZnQP0zy
         WW1FguM+YoKpYbx/9ryQt/PuvjM5PgxhCY5l0RjR/irr4tqEl3y3hC2ueLRT12/kkbI+
         pz91/Fc4fOeQp8YVUGRkI0ypfstdMMmyjSvXKLGd9/bg7xHJM+tFBMl0+GF5ehnr8TEt
         v8dMordW9kasu+sF66ABqQj44AJE/XXkZNcll5Ps4ILejHpGM3GMcC8jn9P/XNQnACVP
         sz5NHURMdp1zn6OebxCOAXRm0Lt3yWh66WHQHqwXv1Du4B4O+z5BMk660UV+txZuJ+Wz
         5kXw==
X-Gm-Message-State: AB4q+uE9uhwdGKHXsEdTKt7tz9/yaEWqnWMFwrxgNxzqnem4uakV1l1v
	rEDOjKcojwsmARXg4Nq3YyS5PIdm2PmC7qsr+AC/uRqLTv1FHUPheqosjL8ed34PrMlvT5NpFtS
	gZfXvu8UvUfW4GnZvvRRA7/QsW49p2bswjrZqntM=
X-Gm-Gg: AZFdTZeR5xoKIReXBVKzS7BPEhnaVxy5xDEBWkw2aPdzlkFZk6eeKWDUr1xM+Bym7J8
	SAFO48XhiIAKjFKab0YN9ikZmcBYl5rAhHmABFI55DRBxLO2y/UtpwMfTd1MeNmmLdQfYvq+t+N
	JrCNd+wk4HP405QmxddJAgmLcKJ2UF58oSE4MlWITVE+oNZzFdkqYioBZ8R2gU921mgiNtnfUsq
	WBnNptdrvTFH9GeKGz6bPeb6tUMkeM8XiwEjlyKwojgHEOF1xzqTTwCMg2ZdKSw0M3DW7mYhxEf
	RMHliq82KCoPOqxQ/An8Q9oRVeXCmRt6bLO5cTqY32RHowFYh0AJb7dyQPkjjqsXzpvFTODe/uy
	zXuXnSadm+gMRG34Fz/dnHUABjsTz1Vx+W9LM7cHMvj3iQj8oHtD01JJ/j954kU9xXZSRy8GweB
	U8DWMG/7GoznZczkP4pWjrwiVXdgo=
X-Received: by 2002:a53:d015:0:b0:67b:f249:5b16 with SMTP id
 956f58d0204a3-6820eb60aa8mr4834577d50.55.1798396453179; Sun, 27 Dec 2026
 10:34:13 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 27 Dec 2026 10:34:12 -0800
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Kiat Siong Ng <kiatsiong.ng@gmail.com>
X-Google-Nh-Sender: AW_J_Uof4ZgZO5YPELbT5kgbkykUj45PP4m9EZ5LonhHqXqpuJA11LePRGfPt2JBYPY5-Dz1AsJ9W8PzPltmYSKEE5qikG89nHSKD0x82bRZYAalOpyMFIfkZ4aO8smki0OXCst82PKoaVqJiyWiSydOK9-DAWS3qMeKx98nFXq2KY2BEkpqqq8yXeRblVkgm8-BOYD1c_IMGKe98EiY1iAiILvsM-nYPX6CcdI-9mvfncLwvXah-oBX7cbIs75JYzkBB-Q7Wg
Date: Sun, 27 Dec 2026 10:34:12 -0800
X-Gm-Features: Aa3M54pQiGKTnr2Czv40fCP6z_eGwZU-EZ7OJDRLNQMbmNUnVALniNIIbGxgXDM
Message-ID: <nh-0d25fd97-8314-43f3-b948-7c36ae454b69@google.com>
Subject: Btrfs ENOSPC recovery deadlock despite 102 GiB free
To: linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Btrfs maintainers

I encountered a case where Btrfs on a 2 TB NVMe development machine
became read-only and could not be mounted read-write, although df
reported around 102 GiB available.

Environment:
- Kernel 7.3.6-17-omarchy, btrfs-progs 7.3
- Single NVMe, encrypted with LUKS, Btrfs data SINGLE, metadata DUP
- Rust/Cargo builds, multiple reflinked benchmark targets

At the failure point:
- Device size 1.82 TiB, unallocated 1 MiB
- Metadata 23.04/23.50 GiB used (98%)
- Global reserve 469.38/512 MiB used
- No Btrfs device I/O, checksum or generation errors recorded

The kernel refused a writable remount following ENOSPC. On reboot, a
previously interrupted data balance (usage=3D60, limit=3D4) was resumed,
followed by a transaction abort. A new mount with skip_balance still
failed during orphan cleanup: =E2=80=9Ccould not allocate space for delete=
=E2=80=9D
and =E2=80=9CNo space left on device=E2=80=9D. A read-only mount using
rescue=3Dnologreplay succeeded.

We were able to reproduce and recover writable access in an isolated
copy-on-write VM using a read-only backing device. Offline growing the
virtual filesystem by 32 GiB allowed a writable mount, cancellation of
the paused balance, removal of stale build artifacts and limited data
balancing. The filesystem then shrank back to its original capacity
and both root/home mounted normally with successful read/write probes.
The full consistency check is still pending; the original disk has not
been modified by these experiments.

My concern is that, by the time the filesystem becomes read-only, it
is too late for users to free space through ordinary deletion.
Protecting integrity by forcing read-only makes sense after a failed
transaction, but could Btrfs reserve enough metadata/workspace to
prevent this situation, reject ordinary writes earlier, and still
allow cleanup? Ordinary free-space reporting also does not tell the
user that metadata allocation is approaching this state.

Related reports: https://github.com/btrfs/btrfs-todo/issues/10 and
https://lore-kernel.gnuweeb.org/linux-btrfs/cb72893a-34b2-4937-aabe-4d88921=
c140d@gmail.com/T/

Thanks for looking into this.

Kiat
