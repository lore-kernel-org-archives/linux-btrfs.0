Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797796214;
	b=mfMReqS6QO3z2YAedyd4vLudOxQewS4d8r7cRTgcDAC5lKVgrf3oa1M0FhJTmLKIgioz
	 7T7cPNoehkNXADwgo0kcvNaUlrh2UzlVQS8EjrE4TBJcSzjBFVPWIP/0hcXGDmejZRiuj
	 PzHDQ5RVsjMC04mD2Z5Bc05q+jBVsYagwe2WYjpaNH4/nj0/+Ux025dwdyWhPGo7XyKPV
	 Pvo+QGIGL3JSHAh9cyDxDc9+xAYgTFr0C+Z3789/gzpsoa/q9P+Kp6Pb8D8TTsSUeGY4G
	 JWUmRfdpAgt5lxjR0kq5OSevXmwFDsLidYDR1Ep8tBxS3UrpVoZ1KHf9zlaKojc7/Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797796214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:Content-Type:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X9JnG4RdJg+TFImpGvrNKXd0yjevaX+MFbP+Px2FGvc=;
	b=N0x/SgxU21FitJgNC11guYQ5FK8Wk3Vew1SwAG4PsirwM8LDXupMIuoPT0kBK+XyB9Gy
	 ntKOqPXiLEUm7NYFcybKIfnj/7dkcFVigpPWZB17EfFkdnqTXV3ec8PFhIdBl28BNs7fk
	 SORXQiwQeTrx/71sZOBbAjWr2kP/KMwG3sXtDJqJ6qioo/HLZorWLlM/3BWIFz7LRR2nO
	 bQTx4HhuXapAM7fTXvEBG/JUNAiPGuj5PvDdq016L5m5hekjwnbP0tfmaQOYkaTWwtqhB
	 Y4VRsIvwMud0Z/OAb6kYSqInsCfHafuB9VsCUOB6XEMBt10UTLdc5PC+rBD/ioT3A9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0KC3bRc;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1155F606A337
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 19:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1155F606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F0KC3bRc
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so469119f8f.1
        for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 11:50:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797796212; x=1798401012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X9JnG4RdJg+TFImpGvrNKXd0yjevaX+MFbP+Px2FGvc=;
        b=F0KC3bRcFCJ2IHnOodaZnu+H64Crfq6gLaJMaCL8L00YLhUOQb+Ax9ASTnLUn1WcJD
         X4kBAOOTKGNuT7+984rADx+jGfn9b/XpbrRZSiRSzMyPnb1OJBYUgYHBooK2DeUQN1Am
         nqca4aHLpb8AQcmvJPL7sgmqbxtSVQF27OaEwa9COeZYPRv7+K9hkI32jkwxVJ7Tozl4
         SLw7eJ4CynxyqlKX1lzFexXYBh3tylq/R836G9jEKCn70gMZ3tk4rm+37xTCrZs0s4JU
         IAyF1IEHLWiju5Ntoau9EZSPT7baqyMcUWjPZzu//aYNOKrbnEo4pgpWD6tC3/f74nFH
         1iDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797796212; x=1798401012;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X9JnG4RdJg+TFImpGvrNKXd0yjevaX+MFbP+Px2FGvc=;
        b=ZGiDTZb6eBfJhpNPYMiZmLppEKfEc38NFffNupFBdMAt/y/Sd9LDwIIsyGY2sSuzpp
         G6/TOeP3xmo2Nnv8JAxSdIT0Z1ENKAMWDsqRY+3s/KcIh00is2BrS96iOBgvt+Q5Q1J4
         qk4uXrfkRndVzwgoVn/2he7mVN3s8W+7dXLsxTkhSHN0aTH2P6GAWDxLECS5xnNZBULL
         l9HGxnmZWJRuJJrx/1n2I1dcphEp/iXQm2tn0vNz6fwnxNZqyZ6I4W/XGHlulqLM+pu3
         RJXh+1va75NO6W5VDO3pNgTm8Cycne7/R3JC4VPCx8NdGharDBNEwtfmzVxUX7b0exSF
         /dsw==
X-Gm-Message-State: AB4q+uH7qO1thGXb+E1IpabuZKi+v8cOZsRYa0yz8d3zcsbWfzN1n2+J
	7AXTy/XfzII80I67Iepqcd0Hh58sIF8Hj2zuHTIX7FbvARz8CFKNk0Nf2xLNQQ==
X-Gm-Gg: AZFdTZfGOE7JxGNRNBckpf0tHQEz751r1dgeH3Qgs8+KTikKWWLJ2Dqhw7CHjTs5D05
	JpjhfzEM/bDcsPxk8XzX9q//WnAO0X8dSiAtk+r12m+p1EA/6pt169mra7yUQlcTMvmWJyC9K40
	ndQaP3t/vJv7VrfURpRMpefuhmZoEgR0+Xyr+gqzU7IPbZ4o2Dz/qvsM6u3QYQKWwrjOepbH13S
	Fds44pkzq5CA1deO1nymXGhgVF0/+bk7HdL0QLwoc1lquc6kCswiLHKQcM+lTPIGTOsnLoZh0lO
	C0EZmSwYMQ2bj0KDUnLhYwd83tLWGP1eR862kim2jr0ilXh5jlC5iWWPjXt6k4OA9xjxR9vZYwk
	w95lUGkX9VPXWnt1UGDbNPulQFAMQdNu7DoE8zRZ20D0BoVOerrS3hmNy+iuFLyic5An4QPqMWi
	zXsGqZ29RrNqmDqwqz493SEHPXIGwtGdTGBwdPIW/GTg1AlDi2p7G9dTMkEgHJqs3SPrVQC8uL8
	N+qmRT4CSFq1cfY9WOabFI2CVefZ0TUPPqYKvD157O0yKr6MigVslLGevKMHpTTv8reunM0VnXd
	STNeq7hRzyA9+MnpiEYM8jtBpWnMgf+f2Tf7hCOJgqdx9MgEKtXkbXM71JTn46ZFDTmQdih6LcA
	CPufpzJHT85NjmOe0MtRBQ7qHQvy1ZTZ8qWML4nqOjAhBKMSG04b7Mt96ornNcov6
X-Received: by 2002:a05:6000:2506:b0:4ef:21d8:f24f with SMTP id ffacd0b85a97d-4ef21d8f3c8mr7912353f8f.7.1797796212211;
        Sun, 20 Dec 2026 11:50:12 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db20:1100:ea35:878b:3ab4:9833])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cce828sm12969884f8f.45.2026.12.20.11.50.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 11:50:11 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: Qu Wenruo <wqu@suse.com>
Cc: linux-btrfs@vger.kernel.org
Subject: Re: [PATCH 1/2] btrfs: split sectorsize into datasize and sectorsize
Date: Sun, 20 Dec 2026 20:50:10 +0100
Message-ID: <20261220195010.1119517-1-caberliner@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220191813.1102331-1-caberliner@gmail.com>
References: <cover.1788417288.git.wqu@suse.com> <9eb239fc2296eca51494c60a3cceb71423cbeb10.1788417288.git.wqu@suse.com> <20261220191813.1102331-1-caberliner@gmail.com>
Content-Type: text/plain; charset="utf-8"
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

sorry for the number of mails today. Five in one day, written with the
help of an AI assistant, is a lot to drop on anybody, especially right
before Christmas. None of it is urgent, so please take your time.

I should have started with why I am doing this. I run a home server and
would really like to use btrfs for its disk pool, with raid5 for data
and raid1c3 for metadata. The disks have different sizes, so btrfs
would be a very good fit. But whenever I tried raid5 in the past, I
sooner or later lost data. I had a backup, without it the data would
have been gone. So I do not trust it with my real data yet.

That is why your RAID56_VSL work is so interesting for me. I tested it
in a VM with virtual disks: power loss, missing disks, scrub, replace
and balance. The mails today came out of these and some related tests.

If some of this is useful, tell me what would help you most, for
example testing a newer version of your series.

Thanks for your work on this, and Merry Christmas!

Christoph
