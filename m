Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798301856;
	b=ZlSESW2WmnJ8utjOnZSyglTVmVyOGrcs4wgDINd8Iu5V9k2QOv1XVWjx5EiF3C2GUEMR
	 VSm4iUlj4Sm1kXxG8U6kqCW3DSkeQ3Oh1daaRXkveBnbRjd2sletgE2nZeIlSqgitvSn3
	 LBMz9fqzoTT3Da0Z7puOLlIGFzQpm4e4JoH9mtq0nDykYlhg+YeUu6OkldbHs3SM/n2zH
	 Y9Yq1WSx4OoGGxVa/1YJJSJqsSpXCGs+QjHuUDZX0xM5DFy1ecG9mU6CvFy1hI3h9WnEz
	 aFSS0WfPZ2mZG8VmrYOaKnK4KAOax/ep6bb6bkOxgt/OTBZpmUkxo9YzZ1maa1hmDSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798301856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nU6dveYtN61SHOpEtpC/W8GVHZD0rOm4rbJeV1BNseM=;
	b=JSG4FtYNhVpP7nKd526DMDT3MhB3kwJqSpPPPcfD1iDVYKdayIc9S6xkvBstG3/7/4gz
	 k6ljtaGd7ovMV8Wqb5AmaUMEHXbs9QUoijgmJcvRBNxXMI+DKxqpa9ruSomCFhNVuS38G
	 F+ALYB1IGQnzEm3Xqn8OGqkm2akO4nhVYRb10FHkHbwrkoXp274ZXLHvTdU/hvtxJTDdJ
	 X3l5QxGz0FjFXqJ4dol7nsaZS7g/YexnAv5GeTwj8NMSp3Eb9TIHNQWjFVBZnazsVCNkK
	 5+uGBN0+WI9lj7qL/Ajvs9fru3EDm7GP3gy0SRBPavJVdwetznEccn5so0Dhzihmd/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tjb0ppfC;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB4B8606A31A
	for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 16:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB4B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tjb0ppfC
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso38341725e9.0
        for <linux-btrfs@vger.kernel.org>; Sat, 26 Dec 2026 08:17:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798301854; x=1798906654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nU6dveYtN61SHOpEtpC/W8GVHZD0rOm4rbJeV1BNseM=;
        b=Tjb0ppfCcqbmK+DsKGcCAEZZWy/FcwFomWFdZ1T8bIz3hg07H9vMOwOc5YB0LE8TSk
         EagbWkxQLZAwkUZhXIX6nOuDsxtB1TrgdGRvED4IISLcTF1tBFEhM7i2ZssHqfbQieYu
         IwLPqntsj29ezEa4CbyDx1UM5IQlpZ3kecI5tGxUQbsJVkN77dhHyh5bWljWlv0VKV/T
         /jM8L8ZhvTA1m9+bEt9jdIwB1VyaKm1U5lH6Qf4mqtnyVAMC3QM3yJaLtomJBrXLS7yy
         /Eb53UjvrgpyMK/kyN8BypMidGyiFWR9bFNKPB1N8ckLjNzPlQM/1MITX3b0X3t8FCr9
         xuzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798301854; x=1798906654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nU6dveYtN61SHOpEtpC/W8GVHZD0rOm4rbJeV1BNseM=;
        b=BFd1z98iyNcRR3ZOJuKlypbEHfSjbNM7ce+rLkZEgfmLPbg8qFs6Q3X0+RUE/ZDxb4
         HGzcCjlalzsp/NNxrmWG3l+17m8v+tO15V92forRBisZ+Cma8Wo5eyE+95E2dCb884ex
         9gvtOnlExAapGyoG24ptxyCoeOaKx57ty+VgRI5uew+IJHHqb8Psoiro9pzc7bnEiM4O
         QEb55tHl09M7xTrbrExFWNbW1HWvYeeJXXOhluQ6nLJUM/psq/IgFp5xzvmmL1YGO+7s
         0HjQ0ISJduFvr6lhs501tWwFl6GIdI48clruqmZl13Zx5vRuLX7+cPSUEn42aoDHtdvY
         iOcA==
X-Gm-Message-State: AB4q+uHlkmaRSxnXOZJMIYuber7vCy96jWRuLd392tHpPRKr9r/0Cn/R
	P1GSz/sHY4LRtv8VGAgQvpmuYNB7pNHb2mVHW4j7pW6RgyHwbpxjdp1gu0j+AQ==
X-Gm-Gg: AZFdTZcb6PTIVmdNzBL3qJR+mqDM0vaIPECaQd4NpK/S0/LLHj69OaoOMd6IfSVSQ0e
	Tk9rvRFYiET+keYZyks5x2SEqbT78XwUGfQdu9pnz5AStDkzLzPrD/S/RwEF2/5TfkUQ2Tw0MNM
	yH4bpDDm7dVxNOn+LyNiz98M3g0T14A7+o9Ct0k4LBI6VnmApVoWVTNlb7L/PUumgwfSVOwV2a4
	3h7qYJTJnJcv7vbSD+0WRU5mziCr8P4ewwvdxNxOMD+Cb4kVuNSWwtjd00F1aRD0fHQTPsis1xL
	9ip5swVlwg3zzEGYgRkVOD23HGPJRzFmM2wrV8ijeOHLTQbukcD8Vs/H56mHLMbqVF7IrQIYhFu
	ZrsIjiHgug91IX4p3/yBfeUTWQTeSbyE0Rc7IACD3RQSGHWIdQ7+Ltv2+gfl6kPY18uGr5aCk0Q
	5KleuLh6PjflollLCupg32yAWGR+0jYx/B7wn7E3LdL5tUK2IAoSPjxm3k/dWSPphn63chamuOk
	c6wyQMda5K/tEi6s+Pf5wdrSgPXBs6Jt+e3RufIJPQ3QvBgvENP2fH287UnfYgKd1NsEyMkPcgM
	+ruDRvfTr6IGmEZ3GqSxvkRYSBBUOwi/2D+6PibMIC/+Gu5n2f5SjpBAKGjheVlAsc0GZZMuq3R
	xJ8Txn1LxooMOgRaJPd08vmk7NA4QBdcOHS2E3DStqA==
X-Received: by 2002:a05:600c:8b71:b0:4bd:c099:7cba with SMTP id 5b1f17b1804b1-4bdcf8dca05mr235621825e9.31.1798301854005;
        Sat, 26 Dec 2026 08:17:34 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db35:e900:eab3:9fca:8314:a338])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4aee05fsm405258245e9.4.2026.12.26.08.17.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:17:33 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>
Subject: [PATCH 0/2] btrfs: scrub: go on after an unrepairable raid56 data sector
Date: Sat, 26 Dec 2026 17:17:30 +0100
Message-ID: <20261226161732.40677-1-caberliner@gmail.com>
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

Hi,

if scrub finds a data sector on RAID5 or RAID6 which cannot be repaired, it
stops at this full stripe. All bad P/Q sectors behind it stay on disk, and
data can be lost if a device fails later.

Patch 1: an aborted scrub is reported as finished, if a super block was
         fixed too.
Patch 2: skip only the affected vertical stripes and go on. The scrub still
         returns -EIO at the end.

I tested patch 2 with one unrepairable data sector and bad P sectors behind
it, 5 runs each on RAID5 and RAID6. Without the patch none of these P
sectors were repaired, with it all of them.

I have an fstest for patch 2, and will send it after the patches are merged.

Based on for-next.

Christoph Berliner (2):
  btrfs: scrub: do not hide the scrub error after fixing super blocks
  btrfs: scrub: keep checking P/Q after an unrepairable raid56 data
    sector

 fs/btrfs/scrub.c | 57 +++++++++++++++++++++++++++++++++++++-----------
 1 file changed, 44 insertions(+), 13 deletions(-)
