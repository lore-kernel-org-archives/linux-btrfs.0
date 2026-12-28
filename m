Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442746;
	b=3O5I8bjAxFUKWUyvxbE5/znke73o2oby3ndZkutKIYNPWhR40Z7doVHZuDyHJMytnV3u
	 iKMvT42Of5T034iN5dT81QhJfB+PAtiVXGehjxoNNIDHgaC69AMoyl2vTCFK8CXUFNfI/
	 gWD1FCm50LLAOoicLHIXyD3dHhbssx2dZP3lvp3XXuRy3Qto1waVFKBaD3As5J5c6FOXV
	 lbFuWqNH/RTNUEVxTnmWvocdlxPfY5+Lrq0bbSRAqO5UsXc/OLJA4QXA5wWQPVQ43oS1f
	 spDBH2V0yo26EN+zseeMWX/FwnsAPecTTeNlwImfJrTQrIq8rYMOfWxB2O9t4H79lPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442746;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZRv7LOCyE2u1Xe8SEW/1eHsVg3XXovxQLwZ+qrWN5zM=;
	b=VxkyK6JnkM4EhqNSc89QtbsmN0yQoMj7HD41qej8qOoi9jZCAfy9iTW/3rhz3JM2Gjal
	 hNhFi3Szf2NfuKbtptngrDPaB2QRfJAxi0riLxHZRuCCZIVSHfWvK0epy1i2iEsz0Nnmf
	 Xiu6jIaGnhzsoLfvtQ139iUe0Y53gEO9nZAIXKGYMrYbkBXVQxr8iubRkohDaoLk+01FP
	 Qk1fltVAr6m8snML4X+pEpn0IQ9ndDn6Z2gT2YiHn26k/9TSXdU569GQyAeQO3jbRjVzM
	 Z2zP2KeGMOjsl0tjT3lgPH/Jd+P6hE3/eV4DTva855vbixKIWQsj27WXqCiCy0NB62g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bDqfB6qd;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D01606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 07:25:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4D01606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bDqfB6qd
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb779be7fso32805845e9.1
        for <linux-btrfs@vger.kernel.org>; Sun, 27 Dec 2026 23:25:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798442744; x=1799047544; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZRv7LOCyE2u1Xe8SEW/1eHsVg3XXovxQLwZ+qrWN5zM=;
        b=bDqfB6qdAsmaLd/6rFCB6/33niJKxgi4g4moNzTR7PFD8FqHGBrHJ+QoojLIhx2pnd
         TP1yC9TnUKxOHnK73ClyCj5Zna8dhL3YNGTDlBNm5L2uw0FkW31uqRcnNXP3eSNRZFUU
         46bga2O0HOhPdwrvL7IrwbD/QmFt0THGuD9NpMZHxnGHCW5ypTmy/qLmVYzcCn5hY1yS
         O/uk7TNMjkQhujUa5EXl179aRXGs3of1u1GzGzzchzqM2Ec+EsBELSdVv3azU51lMv89
         KcYwl8JTOo9VPZ1877cgm0skcSyZARR1lsK5FDSIjfZ5LTmTwDY4ixlzhusL8NHpfjwq
         fI7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798442744; x=1799047544;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZRv7LOCyE2u1Xe8SEW/1eHsVg3XXovxQLwZ+qrWN5zM=;
        b=eaYOkMXl4HtHhhzs/WdM1bCkt4Cp0yiEVb6XNHYnS5Ir5BvveYn6MKBKO4mKf+jAYu
         VjQii9NLkIBVM/v44b02Rv7OqfdHBEY8RG9eFSRZ2bKEPeqRS0Xy1KhaZM2zVsD4TQdU
         l5jvpSlv8uZJJ/f6Aayrg5ODHMEPr39zNuBhPuSKLOaE/iZ/5KDy9kxP5eq/B0eLrpz9
         +AixqHoFvRH/G1oYW2I6zEgzhGlLK+jq7JXR+b95sUOc7i8bSCXRoG9akSBIfUyEGXwc
         1ht4DhLRrzszMJrZ4jkarf676kZR4QDD8dq9nEsY8ynSLdrHkjycpKi1PFYffcknzgBY
         DV2A==
X-Gm-Message-State: AB4q+uH+IK50JsGKZxqSdcpPJNPQSsDPFRh5QwQeIRpen1DrymH2atCa
	P/7o0rulaQxAppsaaKQJRskDv7W72f6enugTLfO5AecFOtuz/eiDHTOb
X-Gm-Gg: AZFdTZdDazUm/5wkWLyODvXzRdGrI1oOv3mn8PrLwGFHd+dw9tUKurh1x2G3DrFdZ9b
	jmKahBsR+b+FzTK9hbnT/USUawBjdONn0eEc8w8iVl81R3R4DnZ9EVbVoUirzcubb7MvdoeYuZe
	vRwzXBU7ruVO3ys7/WD4qj2xAjQZa7yj21iz+y6HxQ9ViSoIqE2+O9UGUOX9un9FzugYm+DK5WG
	kyR7sfbzd+CatyR0Z/JtmH74GSS0wz5HtCii0ru1QLPOtaj9uxgq5lg5uNa9fZIl+440oeC9U3Z
	+fdhUwfZjehwiz/FBHGlikxkNcbir27X/oCPt9NjSs8dgADeWSZiEd6ooSSyNf8kpPMBG35A0b/
	Sb8UUDtkJJPcwj5rgnOQp8gD3q+6YqQREiw0gQZW+DrIr5ezkqhGY8ICKeQSqwCyf8iuN3+tFhx
	ejOQgNg83CDA0NFAeidgP+R8kyos2KoI/xvM1sbyBG0nC16Ecs5nzGva0U4PgpTPmqrOvUxyqa5
	/NCO1lDaGeAy750Hs61Hmgtt6MTzzDRrlSIxRRwNLgEbKrhMMKcNshSmwR0M8DzD4fNZ2qTnmXC
	DqA2gBB7vmQqca9j2TCHZdLwIY9ZrY2oXk91X67odseKlziYlZ7UWeqcEmXoJooHJFUD5g38TmN
	W/kYMma88VV37S8Gql2stxim3c6H4/l7sohV40s8YjfI2ibrZAe6hD5YHIwxYnQ==
X-Received: by 2002:a05:600c:3b9e:b0:4bd:d203:9e33 with SMTP id 5b1f17b1804b1-4bdd2039fbcmr302290505e9.32.1798442743796;
        Sun, 27 Dec 2026 23:25:43 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db11:d00:9815:1039:7b73:d700])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4edd25sm680993835e9.11.2026.12.27.23.25.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:25:43 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org,
	Torstein Eide <torsteine+linux@gmail.com>
Subject: Re: [PATCH] btrfs: scrub: do not use a wrong rebuild for readable sectors
Date: Mon, 28 Dec 2026 08:25:42 +0100
Message-ID: <20261228072542.38756-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261228001055.1976886-1-caberliner@gmail.com>
References: <20261228001055.1976886-1-caberliner@gmail.com>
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

Hi Qu,

the longer tests are done, with all 7 patches of v4, without and with this
patch on top:

                               v4            v4 + this patch
  my script, raid5             3 of 3 EIO    3 of 3 good
  same with raid6              5 of 5 EIO    5 of 5 good
  the new fstest               3 of 3 fail   3 of 3 pass
  groups replace, scrub, raid  62 pass       62 pass

The groups have 75 tests. On both kernels 11 were skipped, and btrfs/282 and
btrfs/292 gave no result, as my test devices were too small.

Thanks,
Christoph
