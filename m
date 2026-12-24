Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113280;
	b=iRWyotqNj5XsjsxAxb9nhpuPD2SC3BT4jCZUYciwtuLKl884mxvVUYP9PICnroHS0ef/
	 PULRLSqSPD9o2Ifb6U2YbtS5pbamJzD5uwSQezBypqNyseY5fSZ/JKve814X9caEIu8uH
	 at6qXIjeLP+84EoF8e5O3lYoCPso9Y7mlh+UAQ5WQCX44F58o/2igfMSVFDMAiJk7tSTY
	 of11fElH9TEkdtPF7bYc5dbIgxdKmWTqEwDlCxB3Wt24nKcud+fS9+gS50N+5CW7QMWFK
	 azvaKSZT06Ch3wwqQ1FDaskf8dyBXyKKnPQx4iEgzF2HwpNsCwytLCAV2SnLcDaI1OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=XpULda+W3JcSTI5xObfmohaIMceIloUnIo2fIVLF7sk=;
	b=cjDX0NAUMH5ztkWuvS/5Y3VDepXI0J4E/1Y7whxnVfoC+znt36wmuOtxNohcbALILnIX
	 ziLmTX87YHXApA1kyc/GNWIFfAehqyvX2IM9vnJLTIkFXaA9XSOKZw70RdUFOnFbvx+JQ
	 oYo0OBpzPHW3AF1VQ3yBylynfmKGQzmOxJ2xd5CjtwODcTZzmSztocOIGT8cMNGX8v4M3
	 GBv1tW82bfdXztSsYye/kT8zbVvmI7ERw1PioBHme743QiqFEtLA+eZcahzGzdCmL1oB3
	 aVcxfHPepRR+YMZL5lW1pzzoySuJOzwbSMDDOFRI+5oKBkkfo7C6Q8+ZpxMrQuYrXPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Nf9b7/mc";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E210606A31A
	for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 11:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E210606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nf9b7/mc
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-49d05d51553so20617715e9.2
        for <linux-btrfs@vger.kernel.org>; Thu, 24 Dec 2026 03:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798113278; x=1798718078; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XpULda+W3JcSTI5xObfmohaIMceIloUnIo2fIVLF7sk=;
        b=Nf9b7/mcRj0i9Pe4Z0S3Fx3NPETp9bSwKzjbAtFfRK/C6GSz3UqlrDkozbPhbSRFBy
         ZPAcA6FQu+J73xv1hYvKcMyK4NH3qbXZFOxZtP7qkPXz/bdcfx0KXHi01rmDE59+xgTL
         vcmUPcRylT4VrCfLW1oKaI8xThD4fs382KO9aF78bMCRT1Tbkg6+B4wdZTd3+MGyQJEf
         9CwTvb9y1IEr9yy9MLDycFm4JE07ij1wVJ4PrW9YKQOGN/QAnWmk4swZhX/fWRI4nH8N
         sb3Wc9WoYu/ssSri3bAanE3wtV6wEa0A8tYe9dBzESRqSXnYIQoWmharyBE8fV94SvYl
         3D7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798113278; x=1798718078;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XpULda+W3JcSTI5xObfmohaIMceIloUnIo2fIVLF7sk=;
        b=nC/TTn7Mfmyxzttgz1+fAYkICLkzTLJydYBLiRd2EjN0PqxtH3IxkaH1m36QNCKutj
         CecZJK0Zs+QR0pgaVYC4ap74vE4ToK4wqmRWW0MZ804e4ZKvROBBvpM8ZmnXtUkmyWNV
         Z8bbdmfncndTTTbQ7X/uB+AvTNAv6+fMsb/VmHdEHTj+dXOQFodrxmxos4eMLV4EAUsD
         4eg6/mm4H8Zm21zkZJCSvafmcg26FvOkvntTEGCa7lZcsAXZAD1j9FvC+5cMDx9N04V3
         BPLTjUYwm7lxsp0wbU0//DtOobkeEC1fI8i7bWlp7ozHp/NZBgeDWlF4x30sRrhrMV/S
         ZY1Q==
X-Gm-Message-State: AB4q+uFgUs/oeb944XbVwGkeb7r0kPtTmDY7jNoEvEePuTb+6H+Vi69L
	NpSVGZJotJ8HbtsC3fVlj4mshOkBrG5ELn+rUJViMz/So2GhCs3wL1+n
X-Gm-Gg: AZFdTZdIBpBGIUM2NhAzngbzgZQlXlfHZocKNdVj66xstE98/AU8xd2Qa/++tGEmow8
	12wk35rs+gXEqULVojVP1FU+MJbAuY477QFn5JDR9k3js5zf1kOKGQd0QXvTsmg6sTPLalNshGI
	9n//W0CVaAPSDBVpeQ0WHUNkVYteyN/r0vuVrtHkqpWopUo40qeWc9eeIdEkIxFi7NzR32mxr24
	mIMOCr1AyWKVr3+jn0J58tO5BaATXRDKkQqq+dyzFAR+zzcccxDcoZ599xeoikK1UXz2UbfokS9
	MZBPdeZ4rfHgpFmsGAqwo0zbkAm1gyTyd98fQwHYSYBKpGvJnDzTDJazFk358VLC40Can9yEjHh
	G4iGMhENnQbiKRKu3fHGKTA2wNXfW+IviMMDbfY4aNv32Gywp98oe/hjP9n4vZr5iDP4cYg/EaZ
	zYZcDLud/ZeX0vRXbB2xTB8Ryg+GBJDr5A6ZI/9dCHq2fsxer7+pyOkSoI9X+54u+jwYwDbGv7j
	tvxNTWLB8Qj5x1KJfKXbc+oFaCMx62k8dVVU4MfaX7mIB+BPnUZUfudNah0RfGHHsIhOXxem0QK
	mAoN+TUwvFKykXc7k9OVJ+dyQ2/FTRLqLWdpYZWfe4WzzPqM74ouTWmDWcSriUDUfXNqURFprFN
	ZTkyc2IuxdLR7npVcp9/yM1wJzPsMvcOhyepuSEK5ps5Zv6cW0Tcupq2y9OwbvRk=
X-Received: by 2002:a05:600c:4f4a:b0:4bd:b570:c596 with SMTP id 5b1f17b1804b1-4bdcf8ba046mr153499775e9.11.1798113277586;
        Thu, 24 Dec 2026 03:54:37 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db19:9600:ee97:63eb:5889:7703])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdd83888d2sm118344025e9.4.2026.12.24.03.54.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:54:37 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: fstests@vger.kernel.org
Cc: linux-btrfs@vger.kernel.org,
	Qu Wenruo <wqu@suse.com>,
	Zorro Lang <zlang@kernel.org>,
	Anand Jain <asj@kernel.org>,
	Filipe Manana <fdmanana@suse.com>
Subject: [PATCH fstests v2 0/2] btrfs: test RAID read repair and degraded RAID5 reads
Date: Thu, 24 Dec 2026 12:54:34 +0100
Message-ID: <20261224115436.876387-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Both tests fail on an unfixed kernel. The fixes are in this kernel series,
patch 3 for btrfs/369 and patch 2 for btrfs/370:

  [PATCH v3 0/4] btrfs: raid56: read less for rebuilds
  https://lore.kernel.org/linux-btrfs/20261224100735.564359-1-caberliner@gmail.com/

Changes since v1:
btrfs/369, all to address the comments from Sashiko [1]:
- Use the logical block size of the device for dm-dust.
- Create the dust devices after the write, and get the physical offset with
  btrfs-map-logical, to support mixed block groups.
- Mount with the device option, and scan the devices again at the end.

btrfs/370 is unchanged. It still fails on devices with a logical block size
of 4K, as common/dmdust always uses 512 bytes.

v1: https://lore.kernel.org/linux-btrfs/20261224100750.564578-1-caberliner@gmail.com/
[1] https://sashiko.dev/#/patchset/20261224100750.564578-1-caberliner@gmail.com

Christoph Berliner (2):
  btrfs: test read repair with a different bad block on each mirror
  btrfs: test degraded RAID5 read with a bad block on another device

 tests/btrfs/369     | 99 +++++++++++++++++++++++++++++++++++++++++++++
 tests/btrfs/369.out |  2 +
 tests/btrfs/370     | 83 +++++++++++++++++++++++++++++++++++++
 tests/btrfs/370.out |  2 +
 4 files changed, 186 insertions(+)
 create mode 100755 tests/btrfs/369
 create mode 100644 tests/btrfs/369.out
 create mode 100755 tests/btrfs/370
 create mode 100644 tests/btrfs/370.out

-- 
2.98.0

