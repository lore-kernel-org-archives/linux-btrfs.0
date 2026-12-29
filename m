Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511205;
	b=epYvAO3EgxFKOovblOHgbrc+HsdAj7+zoH+t3qv1MGc1DAcKdNcyP1ysoeCYgNgssnjF
	 ILHhQTd6VpjuDcH76VpjUm0ky0PM79eOAWrQ44s7coFZXmsT34e3iDa5wSNQ6m7H3A8za
	 HPa3v6K7mrx7R+NA0LDolgwD0ypTn+R8XSc6na7O4n8M8kPfs5Jsl4FLA1fGEhNM6u+A2
	 BAzXV9hemgnhyBMpOiOJbxMWG6cMgftPmJJtydonCEZL727vuLXWa98pYsr7+dEP/GrU2
	 4zVWpzlwnhk8AEijE1ihOJKw2YWX+V6hQ7QJGdVFTHKGv46wleTEMJFFBX/OAcy1bvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=y1bW1+EuqHxnau/+8S/3ydZCtohvMgI8pkDlzy0GQIM=;
	b=aR1d7/E0NaQm2TFYfVcD+n416N2eifb/qnqZXbhK5sIQayoYHl+EqmQJ/90KFy8MJlD/
	 oAMsQaReL/atHcO/NKV1x8lxsMdmH32czizwEXJeRaIZjJjq/wDMNDA3E4Geg5FSCD/SB
	 OxzAVeHOfehlCKY9DN/lJ9zeqO5l4kZ/TCvp/xDUtzg2I6vZRcctuSh3SyGWOCU+rBzH2
	 Cw3HkGkrABYMkO+HiOmT5cosQEJeRmrmbdl4adBlgOk0eZy4sBhNYxRC7U0lJt0G2j7G/
	 feaNE8+/ACJsbJhwM+d01Tp7w56JR/u/JVcIuyAWuUj5H/rhShe9la1iiAStkGvmJnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rZRAwNrV;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF666606A31F
	for <linux-btrfs@vger.kernel.org>; Tue, 29 Dec 2026 02:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF666606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rZRAwNrV
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1aefd1bf74aso5617126c88.1
        for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 18:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798511204; x=1799116004; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=y1bW1+EuqHxnau/+8S/3ydZCtohvMgI8pkDlzy0GQIM=;
        b=rZRAwNrVbLUsoBwHCAA3xmP+m/ndqFelE3iUha2sk0i9Gqe9dYVAshUMXs4wVG/Ac3
         dUiWNqlPw8KqVc1HT/HGBpM92LtDK1E0tI9RADagHHP02UH7e+LFQCfQR3bOdiRh8Tci
         6yLfLP2WXvVgkaY7yYePqM30/aPWsm3Wj68qRACTcCdGaLHfdlsjXoQ92Dvd9nw+9TsU
         1xP6EkFMvySZewiSpIqETWEn8plyqeS7blb3Rid7eS/q4wxmAnJrVI1joR7zzuRFRxwo
         FVekfcMOn4RqOMtMWWtDQsKhsiGJFqFmtLjQ259DnWl6CsZr/Ru60sw8+iCo7SdpQf57
         7zcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798511204; x=1799116004;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y1bW1+EuqHxnau/+8S/3ydZCtohvMgI8pkDlzy0GQIM=;
        b=RgkgdejPqYBJ2vc+HTDtWRwSjOEbS419stNwgvMmwoqirMbhK/k3hGclT4nBsoFtLa
         NdBDWr9y5S0hJjtwviiLYWJ3dqxMHuxNZP06K8Vo7K4W421Rm5VEsfU5ASe++oYDjpHK
         eYAu2LSFgMyrrmxm+AGwHemgn+5fD7jUwu2O1A3hngWeFrrmtlfA5xSvprbJqHjprpkf
         DFer8cFXq0df1sB1czOG68LWOolsH/1uqzuDE0Pl9Epfkdcuu1IRijnrsgV85XyP7mUi
         fIQSrIvGQ//e3BcLPgwrdz7eqsNUWtEmUDbi8LxycjFRN+42iT/ykaf+jvnKfjlzpAqc
         MXtg==
X-Forwarded-Encrypted: i=1; AL+hErGb/tj/3wZoLpFcStCOlYv6JiojWJMI1w863rWVcEUEgFNbfjiIid0srDs0mSZ1if7Qzf27IluvSBg/KQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGlk61kQzQhEg225QCeDUJIqVYcul93Jgb1FBvH8DrONfUjsCGE
	V36tnu6Yv+EjJ/3Qu89FUFFCQZErgXLOJ3i6LsU+3CCWtTKMnX7HbMBha/WdQkPDjdQ=
X-Gm-Gg: AZFdTZeVww8bzbTQKy+oEdaZfeMHKTuV/D3cfk6jcU5lr66/eyB/L/ZX4c8wrAQOcl2
	SbmVQB+hCAeDAzYOSjr5Cb7mmLY5ZXajblAeitCR4WFC5/6LjxEH520CHFYzwpXA6OS8X2wnjnI
	4HgS/NMpOfBsCgB3YAtqoto1OT8+echLB2TDl0WNFghr9+tY3WFrk+ISKa54nblSQMOWb9Pqd09
	lgSO3Ha32gYoOMAXmj9E+fyyX2Wx7i/54i5V6V2/eYgFHdx+WmhhlEanjRgKkFFVnh83R+Mo9Yn
	LM8FWYpXZXRk2ViGGHIBCNHd/AFzQOFN0LzXEVFMb9hbCkYnZlgFMYqRH8eNoZembZHWkDJ9bWX
	EdfooH/CDBhW60VudyKIHdvrm8kWva/CU3OxhNrvnxggLENk97gUxMNjxEkLCkWSoRpph5/AUjv
	CVfGUocF4rLicU+vZocS1r/qhxp5x/gVCw21cNGHPdyCcNzimfv//Wfqdd70QRWr/g5XmCirNdL
	GWB2mL7JznBe+toJW2EuO7UfF0kL4wsfM9NKz1ZNcTn4CpX1bdQrNCJAOPfqcpD2lmQcThywYFA
	BNuZtaHG4Fhc7kCd9h61X6+G8B88uFXKMJhjQgd5Gw02UtYX+EQfdgHVwMN0lej0FhyWHtClp8P
	DLotw3yYDiVOuLJD9BJg=
X-Received: by 2002:a05:701b:4243:20b0:1c4:c124:eaac with SMTP id a92af1059eb24-1c9bc60f089mr24745258c88.15.1798511203907;
        Mon, 28 Dec 2026 18:26:43 -0800 (PST)
Received: from nb-x1-03 ([181.91.84.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm99255315c88.11.2026.12.28.18.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:26:43 -0800 (PST)
Sender: Ciro Iriarte <ciro.iriarte@gmail.com>
From: Ciro Iriarte <ciro.iriarte+software@gmail.com>
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
Cc: Christoph Berliner <caberliner@gmail.com>, Qu Wenruo <quwenruo.btrfs@gmx.com>, Sun YangKai <sunk67188@gmail.com>, linux-btrfs@vger.kernel.org
Subject: Re: [RFC 00/15] btrfs: RAID5 with RAID stripe-tree (zoned + non-zoned)
Date: Mon, 28 Dec 2026 23:26:39 -0300
Message-ID: <179851119959.2860179.2594599685843920858@gmail.com>
In-Reply-To: <20261220143932.243156-1-caberliner@gmail.com>
References: <20260619090211.497100-1-johannes.thumshirn@wdc.com> <20261220143932.243156-1-caberliner@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Johannes, hi Christoph,

I can confirm both problems from Christoph's mail, and the first one can
also crash a degraded read.

Setup: the 15 patches on 9e37d187e1 with KASAN and lockdep, btrfs-progs
v7.3, three non-zoned virtio disks in a VM:

  mkfs.btrfs -d raid5 -m raid1c3 -O raid-stripe-tree $D1 $D2 $D3

  A: write a 4K file f1, sync, write a 64K file f2, sync
  B: the same with two 64K files

Then unmount, "btrfs device scan --forget", mount with ro,degraded (one
device left out in the "without" cases) and read both files. 3 runs per
case, always with the same result. "fails" means EIO:

                     RFC        RFC + Christoph's diff
  A, all devices     f1 fails   ok
  A, without devid 1 crash      f1 fails
  A, without devid 2 f1 fails   f2 fails
  A, without devid 3 f1 fails   ok

  B, all devices     ok         ok
  B, without devid 1 f1 fails   f1 fails
  B, without devid 2 f2 fails   f2 fails
  B, without devid 3 ok         ok

For this stripe the chunk geometry puts the data columns on devid 1 and
2 and the parity on devid 3.

The crash:

  KASAN: null-ptr-deref in range [0x0000000000000018-0x000000000000001f]
  RIP: 0010:bio_associate_blkg_from_css+0x318/0xf30
   bio_associate_blkg+0xd9/0x1e0
   btrfs_rst_raid56_read+0xa17/0x14e0
   btrfs_submit_bbio+0x155e/0x2a90

btrfs_rst_raid56_read() checks the bdev of the device that the chunk
geometry gives for the column. btrfs_get_raid_extent_offset() then
replaces it with the device recorded in the stripe tree, and the bdev of
that one is not checked before bio_set_dev(). In case A the two differ,
because without the diff f2 gets one item that runs into the next
column:

  key (298848256 RAID_STRIPE 65536)
          stripe 0 devid 1 physical 298844160

By the geometry the last 4K of f2 belong to the column on devid 2, but
the lookup returns devid 1, which is missing. I did not hit the crash
with the diff, but I think the check should be done after the lookup
anyway.

I have the same two questions as Christoph: will non-zoned write only
full stripes, or move the parity? And is there a newer version to test?

I ask because I am comparing two ways to avoid the write hole on
non-zoned disks, so far only on paper and with models:

  1. Small writes go to raid1/raid1c3 block groups. A background job
     moves them into full parity stripes, which are never modified.
  2. New data can go into the unused part of an existing stripe. The new
     parity covers the whole stripe and is written to a new location.
     This is close to sun k's second option from June, but only the
     parity moves. Space management for the moved parity is still open.

I would rather help with your series than build something separate.
Would either of these fit your plans, and is there a part I could take?

The tests, the analysis and this mail were prepared with the help of an
AI assistant (Claude).
