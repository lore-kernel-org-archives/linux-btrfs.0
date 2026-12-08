Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796738679;
	b=kvH/VpoamtFAdz2qvjGGO96K7keMac1Ozk47itAyvXztoRcWAxOhYnByshrYW1UXSSU4
	 6SY+cOCnFQ5RNtotMo4j0ooQTT+mKoTO+cDLldTN7m6xVmpwtaLHfcU/J8D1eOsZYoBiq
	 gUzsCX9NnTpJYESUqBokVnp6FY/aO4XLYoAAOdwSIJM3yOGy7Rhpwe2xXwDXBMN2I73aq
	 6HIUs0apOVdcs4VcvDn0s7iB1uLjpJOinhOY1toXtTStE4n/gZBCrVGATSc5IqcbXe7tE
	 L8PGZL0NoJKitfTxQsukPcvjgMHS6iD1AAZ71/BNSHJBw5IkPakwrOTMYDQqXTP1XZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738679;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=bCPhIN+Bzh0diNVfEfE+ocQ3i3Y1G4WrS3ujrQHqd9o=;
	b=eGkVrYh/7t0uS7E3hHoV0Je7tlqKbqZdJrFWqajn0zpiHoeIwWga6b3JcAfKuoc7MUka
	 rmuWzKVZ7sWPPThmrDO6n78eQMTGF/KQ5rT8m1yIu3QbkXLqWpAg+hTs+Uf2MKeKVz0mg
	 grT5KTPL5/Waxa/DkQUluTcTJd6h5OvVQf2yhMJYKrHtz2Y4mP6UaEYv8gi3AG3A85Whs
	 B15fiMKoegVb+xgveinVLPnaMWbMIlkpgcyNzSauhTqjgIVcQ9BxiH1thghA+v3/Py/op
	 xXMqBfYI+Gv9d64albf82qg6zq/0VUOmNL6voKUabvF+bZDC63SfJmfMiQny/MZkq+w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.beauty;
	spf=pass smtp.mailfrom=linux.beauty;
	dkim=pass header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=hcepuuXS;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B18606A6BB;
	Tue,  8 Dec 2026 14:04:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B18606A6BB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.beauty
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.beauty
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.beauty header.i=@linux.beauty header.a=rsa-sha256 header.s=zmail header.b=hcepuuXS
ARC-Seal: i=1; a=rsa-sha256; t=1796738674; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=lwmoDGLtA0ad1sSzsmnb3UFNBMaOEoP7mq5C14H3meEPVlepwbzKmVT1XZqLCU7Sm1Ui03wjDIvlzbS/IH1RNA1ZqKLYBzVtjFlGtRFQe6rA7tn0bpXySqa+ka3ZZ9gmuKlbQYZ+AllErXopqZK2oIS4wuYLGp3doGte9xXf/30=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796738674; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=bCPhIN+Bzh0diNVfEfE+ocQ3i3Y1G4WrS3ujrQHqd9o=; 
	b=jIuC1kPmzYtpv2ltD9WRhpY+5FZbM3aoQRwKwHMwvTw3FaD8b27jlachPBTRcUqNZhYZKLZhVkKr2PO7VXnipcqnNZMnKH5OBUOQYIyldBg8C3F6dT/5lPQbgvt/+llB7rONLH4FR8TOQNiY4yOyFBejfeMDMGFCpq/c7DTK0zg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=linux.beauty;
	spf=pass  smtp.mailfrom=me@linux.beauty;
	dmarc=pass header.from=<me@linux.beauty>
DKIM-Signature: a=rsa-sha256; b=hcepuuXSynJYsh2ig2J3GlkustjIn+qoJMoC+Jadu/2AqCDXz8kJ52P9kaHhRm8bQkP+BrLTb6oX0jXsfiAHUFKovHqb9miK8cw9yukmUjqzAEbKWjMhAkOBoE71NfAq5z7bl2Zb9GSSNp81nL32dO8oLs8E3lVM2d5i+nhILcU=; c=relaxed/relaxed; s=zmail; d=linux.beauty; v=1; bh=bCPhIN+Bzh0diNVfEfE+ocQ3i3Y1G4WrS3ujrQHqd9o=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.com by mx.zohomail.com
	with SMTP id 1796738670991365.5202199094874; Tue, 8 Dec 2026 06:04:30 -0800 (PST)
Date: Tue, 08 Dec 2026 22:04:30 +0800
From: Li Chen <me@linux.beauty>
To: "Qu Wenruo" <wqu@suse.com>
Cc: "linux-btrfs" <linux-btrfs@vger.kernel.org>,
	"David Sterba" <dsterba@suse.com>, "Chris Mason" <mason@kernel.org>,
	"Anand Jain" <asj@kernel.org>, "Filipe Manana" <fdmanana@suse.com>,
	"Zorro Lang" <zlang@kernel.org>, "fstests" <fstests@vger.kernel.org>
Message-ID: <1a255f86173.7c88d62175401.7405555802116855066@linux.beauty>
In-Reply-To: <44779ea8-a952-4a0c-95a5-ace64f1efcad@suse.com>
References: <linux-cover.1796633338.git.me@linux.beauty> <2b7baed2-5545-4b10-a15a-09513002f8e6@gmx.com> <1a253a8d5f6.66c910f71342146.3579424100677445561@linux.beauty> <44779ea8-a952-4a0c-95a5-ace64f1efcad@suse.com>
Subject: Re: [RFC PATCH 0/6] btrfs: support three-copy DUP on one device
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail

Hi Wenruo,

> A lot of features are definitely not useful for your usage, but you
> still have to pay tons of extra maintainance overhead. E.g. metadata COW
> overhead which can greatly reduce your flash storage lifespan.

Our target LEO lifetime is about five years. So i think this is not a=20
big problem for most workloads

> There are things like FTRFS or even fsverity over other fses for
> read-only files.

Thanks for the pointer to FTRFS. I hadn't heard of it, and I'll read
the paper and project.

I agree that fs-verity on ext4 or F2FS makes sense for individual files
we can seal. We're also considering EROFS over dm-verity for read-only
system partitions. For writable payload data, we'd like to recover a
damaged block from another copy on the same device. That's why we're
looking at Btrfs DUP and OpenZFS copies=3D2 or copies=3D3.

Different types of onboard data may need different levels of redundancy.=20
For example, we might we can regenerate two copies of routine telemetry
and three copies of mission-critical observations until we=E2=80=99ve confi=
rmed receipt on the ground.


> And no profile can detect/repair such in-memory corruption.

Agreed. Any filesystem can write a valid checksum for a value that was
already wrong in RAM. I do see value in tree-checker catching malformed
metadata before writeback. For example, it can catch overlapping items
in a leaf before that leaf reaches disk. That reminds me of the
verifiers for XFS self-describing metadata.

For RAM, I'd look at ECC coverage along the SoC-to-LPDDR6 path and
whether we can run patrol scrubbing from firmware or software. Some
servers expose scrub controls through UEFI and support Chipkill for a
single DRAM device failure. What's available depends on the board.

I expect communications and Earth-observation missions to run more of
their workloads on a high performance SoC. Operators will make
different hardening choices for automotive and consumer SoCs. SpaceX's
NVL72 plans for Starmind and there are many other orbital computing project=
s are
examples of that trend. SpaceX is targeting 2027 for its first Starmind
launch and has conditional approval for up to a million satellites.
So there will be more workloads currently handled by data centers on Earth =
to run in
orbit as well, and to keep costs down, many satellite operators will likely=
 use
commercial off-the-shelf processors without radiation hardening. So it woul=
d be good=20
to have more redundencies options from the fs side.

Regards,
Li


