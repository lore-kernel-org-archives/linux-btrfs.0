Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173863;
	b=qN0h/wzZNCdhW7FgEOCPj9IUM6vMgMtTyJ3ckaJYqDeZdGdWJfTybdcRdGFR7Kj0CgO1
	 nCLcepIvBGvjtU5QYDziQ7PY4OFd7QloOJRfqKJhduR/CqlFWeJZaGPs0EHt8Zdmw2JGT
	 l/SlfdY7c0R94QJE6MpwHBEpLSCQjpZjoaNI4scSdAHXLP4CY4yE1CNcBWitv9NY/3ABE
	 tj12nC7SApRocIZVejlGSKmxofxl/nmbqQYTsEy0R5Su0tcY3X4VuioRJ6p8qyrR6Im2Q
	 FBCRjSvbLoSIZ3LBMk1UjhB89Sw70AWLlOyGL4X5S51iWPSLwMEFLV+AzvTOLZlAejA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173863;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=RaKhFumtvj2btg2pxw2+DlCWiGbJCOxsHvCoz7Nsk+w=;
	b=pk7HAJI62wrPCBw3LNJ40bJAgAEdtCZSnr4cIwElAxGOhTgTJHHEIrtmog9R+y/AMmtf
	 1ZM3eW4QjX3MikzFYMt2FauOnjbolV/ygNmGnvL3WaQwH6q+9U1q4/5TU7ZtbU6MhTS6x
	 vT9oPoWk/58V2dDj3EEUzxIex4vmnLlqmvUui4XKoOFoRyP7TQNFSzP1/1/pZ4EOg1dCa
	 B7w5l0PzrdbkiSYrOPXB7I2lzI9kXSFstUyRvQfz1I6+hVmvMKmHmf+jmKVfOZEWBDdSJ
	 EwxD/bZ2nJ+rTbi47L7qfrwVrVzt65gLvibmJ2pKy3jmTdqwjoUCSKvLMQEr49/rdgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9xoZccI;
	arc=none smtp.remote-ip=209.85.208.44
Received: from mail-ed1-f44.google.com (mail-ed1-f44.google.com [209.85.208.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEDD606A32D
	for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 14:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEEDD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A9xoZccI
Received: by mail-ed1-f44.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so3079771a12.0
        for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 06:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797173861; x=1797778661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RaKhFumtvj2btg2pxw2+DlCWiGbJCOxsHvCoz7Nsk+w=;
        b=A9xoZccIbviL89H4F5o3Tm1v+LA8viuHTOF0Zlf7V6masRRmpLJx3YYnTRX3sG/u18
         j7qlmEidenVGvCeFE8VHa/Iw4WKkWlXC+7kfPzUBiQOUrHNUeBAu9rJ4yvg48sVm50H1
         fjVcok3o27S/sY225thicF5yFSz+Y1Bs674Wjv8HKLd/j2GkrNeYFlwbQ4evih1CZVhQ
         nFjfmKJtg3S9AWCXv0FrP31fO/gL8sygcY3jNbSJE2mjd9unLFrqRjpD3pEStu0h0FBj
         4zOlWMtuMC3BwFPizuxAnqZpcFFuTaC2kcyMnXW08BcHQAaLqS3D1feshndzvfaNv3KD
         FpHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797173861; x=1797778661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RaKhFumtvj2btg2pxw2+DlCWiGbJCOxsHvCoz7Nsk+w=;
        b=cx6Gn6U2Y7MHJ3TI6rsOv81GDqVoxB2rAZFQzliTh+u6lF/bNyC9tH7mEOjoy+746N
         XLMyL/vKWaR6C8nV5Mis9CCFabjq2BoUjgd4879Y9W5Lzj9za7LlfP0fnKTCWx8re6yR
         5Fo2P0oEHqe+aasi4oMSq6pczai1jIvBbKAqSBbqwRjVA3mz9lActNyCyXs0vW7AppdW
         yTpqrVFt2o7p93ke9Gbow02zeWAcz6i+LSbygHrpcsYq7nPjtkT0InXzYIhNpQRgg4R+
         BI2BZtTyAPOTLUjOad8Iy8Qm/O1YtvuNrKQzWupULq8smJIGmHLtT7SrBAaCGHtN1cLa
         5dSw==
X-Forwarded-Encrypted: i=1; AL+hErEmQKxMSrJ3ck9x5xHRejeWHeMgjNNoLD7ctI1q9j3/dKubukrZZ1jMD3NLZSAJIQlwdBdCmLyixPAC+Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uEkjb/QHCjIxXXy981Ogvr+J0pOUozQQIjrxuXhskvOsz2nNkd7
	omk/jD7KZXJqLeBpQXUAytGMLPKcJSkgNr4a17tMzFB4EefHaSwQ+NuR
X-Gm-Gg: AZFdTZcgDjxt1wAzBSrPOrsxvDWsj92mdtFd207YeB3nGfu56E0veYY64nDiYL94DbA
	G5Orj5LFoQQHb9HOlf5JbmmJJepkwbylhys6HPBYrbvPxPJnRrn6irxEBcYe85H5gt34jH4hdZG
	qt0fQeG1jLXxJ8M3R5TGMgOeUtTNFx0hgoF2BNynK0xXtjGd3peOAex4XX+mK7HGRv8K4Ajb0tK
	7rpo9/Lt/KHrwE0+XdWFyBHjZYmOys3qJ+VpEIB78wRaQQbswq8cy4tDWOtgSgUw9btTvqTYwU5
	4IuoZtO9FZyv61QZCrgb9d4DyMjWXeQH7jD0rl/zxg4VZ17h9WMy5uHR8cgwHqHjU/ZL5ex1QQt
	FImkqNDhDqszOgWOi8Z+oSd/QtyICinPd6c7oZ86bpOkzOuk4iEbCiv/J3oq0W+UeiHjVUjJ6Ly
	B4xGc2ErPSfbBMkgms8KW8DYNmjXXToOIRJtaiNORDpy2qbwf9yg77Seehan/gR8pQLA2+HIQwZ
	JqF2gefOIq5LdOQcbMXpX05coLD/4FhB02/DgjavJYLUrcDAc7J2jDuhhipU2EZAD5Tj9rnPkFh
	8vOux5igcTa+ie3BPEKaJtdMrJFzZCxrHmcKo11eYxfmcK4pg4taOP/l
X-Received: by 2002:a05:6402:1d52:b0:6c3:ad9d:f3b9 with SMTP id 4fb4d7f45d1cf-6c3ad9df562mr1448517a12.11.1797173860896;
        Sun, 13 Dec 2026 06:57:40 -0800 (PST)
Received: from torstein-desktop.internal ([2a01:799:3a1:9700:1ac5:9242:19d2:5bae])
        by smtp.googlemail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0f190csm1083014a12.29.2026.12.13.06.57.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:57:39 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
To: Zygo Blaxell <ce3g8jdj@umail.furryterror.org>
Cc: Qu Wenruo <wqu@suse.com>,
	David Sterba <dsterba@suse.com>,
	linux-btrfs@vger.kernel.org,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Miroslav Cimerman <mc@raidlab.org>
Subject: Re: [PATCH v3] btrfs: end the repair when a repair read fails at submission
Date: Sun, 13 Dec 2026 15:57:33 +0100
Message-ID: <20261213145735.1125204-1-torsteine+linux@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <ax523e2-5VCzCtbU@hungrycats.org>
References: <20261212184520.3529835-1-torsteine+linux@gmail.com> <ax523e2-5VCzCtbU@hungrycats.org>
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

My fault, I misunderstood you. This patch is now moot and superseded
by Miroslav's patch, so I withdraw it.
