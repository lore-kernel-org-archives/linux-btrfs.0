Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173696;
	b=P/cqi9YLKR3euoEobYNmrl1ld57Ro9mRN3KRD4Fsi6L+RYsR6ShPqlJu1RF6QJQBr3zU
	 aucdcw3Ok+pV6hHmsOyY4u9sKBq7Mn0eFxjveK9o5e8y/3Ljipr8clSH1hknokLFN8970
	 R/xYokdlZkIPae0LIJCmjge5izHdLjW1VAfC30YxTHiOTfZ3UdHN2HBVqOx7BXb5Z4z6q
	 TCIlrVanHDsBXa3tqrkiO1aVcAKHyjmOpFqqP/bAqldwmrx8WmSwiU5jdS3REQaEy4uHm
	 yrxGscJ/06gTMlWw37M8vDhtiN+8FKz32F3d3+Y7taLoHSk3NRJvVgmPUJj895LcYIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173696;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1KvzgebFeFOi/FvIfPsZYLB5DoaBabJCzQNlsa3fsIQ=;
	b=LJ6Vj3hBYdEcnkWL8khWmB4LgJHbczaezOK7Y/qzcdUnqJIO3dTrSNfN/eqSE9mCEqMk
	 TYvbuFFGmFnvVK1gOMHCBiMN3VbbJ/xmZNW7y9JFwyWYgy2ouAXUXHz2XykRY1tgRpTu2
	 z41xTTUSPkDZ7EvmhjIyrI3ig1AwyK3pp0ZzPwUZO/vBBAjYvnJP5CLAOPULqEB/e6c3g
	 vuNvX8DG4E6ffTr0srf+LPaY34cOLTjj65SDQBYLQXfSjGyw/4A8eyznz+AjR4q0ZImM8
	 CJL2gyVJpX3EHM+zJ5w87X/Ph+Us9D0dLPf8XktOu4uqosb/T5Y3facOQL7F+wfplVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2lfcEIm;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34E87606A31D
	for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 14:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34E87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m2lfcEIm
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5578d07096so318543666b.1
        for <linux-btrfs@vger.kernel.org>; Sun, 13 Dec 2026 06:54:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797173694; x=1797778494; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1KvzgebFeFOi/FvIfPsZYLB5DoaBabJCzQNlsa3fsIQ=;
        b=m2lfcEImuskqBol2241hKPpDQ9I8CLNAhlT29OSqH2+tvNorlLMVz4D2Fy3j3DMaBp
         vM+rG4WPWFiOdqL3Hm61HCYssTv1dyZuveGjBz/W9E+BFEM/fdyrf5Qa/MbYqeQoI546
         HUKO4o5L3fwLfsDqHxf0yc2ZhtgO6KGRb+wasf7qh4c1fLYVx432yagVr/NkcyFiHr4X
         h6VLMUvTKNe97nbxAY2O9HFc2uZlDozOxILJmgHQXQ8CkDFM2oAzIds60+CUQ9RAVEts
         DgzQyOnkfvBo8BWVKjKtLZAjuUtKSt6xlE4Jk/Ze+lLE2Ffiq0jfNOQlalzdF9X1PAlQ
         ujNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797173694; x=1797778494;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1KvzgebFeFOi/FvIfPsZYLB5DoaBabJCzQNlsa3fsIQ=;
        b=xbPfRDHw0E01dY5tt//VriSIP9uU6t89Dd5P9CRNyZFP48UZNvsvSe4e5bFJ3IFGZI
         RCvDgCZ7PxX1O61G9cCJdboE+rKyrdBaN7zyvSxQ9tGcxQAxqqQ1GrMBzW6XSgP6KWr6
         ALzhZGUcCLsNgPDhz2ZAkNnG2tuxz0oyt3gx9O5kKwKaia1GO/a0O+a6UaPgSCuwIwLZ
         c/pkdyisbnBzlakhsQ4g0qxvl0iGqSR7imYWKJkG1vV35zNACh5E/OYslJ8XHDPw/Wkw
         XPzs3otQiEKaD8By2SKeDgPrkvqRZvwbQ4r9HN7E7Qyi50KDw6gNitrQTDNgAADlCn+e
         o5iw==
X-Gm-Message-State: AB4q+uEzddaqPy78GOpbin4ykp9fUE4vTvGHEatku3J37XRyiyJq/M1w
	fzzZLHlBmDODTQ5S7Bp0MXez5wIG6v5VfZFsqhUgovRhUfD7slxEWQ1f
X-Gm-Gg: AZFdTZccvtC1xnf+dYUAD2moJbuur+4uPy/02Ut1/qhBpsTBmtjkpMCOCHUntoPwFg+
	nICov8BnF7ICyjGqL8uaNZrj/OakKX80ERipnT7HepZYkJ/eP+wkzXOZ4fydYlht1E7aWUmoowb
	q1WiiPbKnWomx3FzwzURWBDvQCny8iMkGCfPNx38v2CrbXH6DYg1v64izQBUQRtD8ZyNs4n8+T5
	Me5O2BbXvDjputd1YFbubkt/5MtMOVGTIdjbyxVnxVpRddDsWIEj7irF8BoMAqRSkZSfK8FTACZ
	7TSkXHxXW5R68EdV+tiNuRFwF1g9gzDbMSheHCc6DDUmvYDD18pQztAeMYjEELKMtw5xQt4WBHt
	HkXDXNw3uUdRleZfiSDataUjSi0yOQvz1kVL/YqzvaQUgdzdqNKluSjDxFf3rdIREmM1UROFC/Q
	oUoK2x4WFzaK5gWCA0HHB13H4l2n/mCXDyiR1G2mCNcvEHs9nKfKMTDefLMAkYKK2FJY+Rq1Gvu
	L2yowcOOX98TK5uEj1SmnxEagl+IIfnQ0f0qXYdbulZU0neDZpn97Y5hrEqf9qYJavCdQCTDBA8
	fIwpa0aN8pe4c0lhGOsOx3s3QTvVFIsl0qI4EBXIMhMacrRlb3Nd3XBV
X-Received: by 2002:a17:907:3ea0:b0:c55:4a9e:a88f with SMTP id a640c23a62f3a-c55e936c18cmr312330166b.2.1797173694331;
        Sun, 13 Dec 2026 06:54:54 -0800 (PST)
Received: from torstein-desktop.internal ([2a01:799:3a1:9700:1ac5:9242:19d2:5bae])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c56017892c4sm70413766b.23.2026.12.13.06.54.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:54:53 -0800 (PST)
Sender: Torstein Eide <torsteine@gmail.com>
From: Torstein Eide <torsteine+linux@gmail.com>
To: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org,
	David Sterba <dsterba@suse.com>,
	Chris Mason <mason@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Johannes Thumshirn <johannes.thumshirn@wdc.com>,
	Qu Wenruo <wqu@suse.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] btrfs: fix NULL end_io call when submitting a repair read fails
Date: Sun, 13 Dec 2026 15:54:42 +0100
Message-ID: <20261213145449.1104512-1-torsteine+linux@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261123175633.2058431-1-mc@raidlab.org>
References: <20261123175633.2058431-1-mc@raidlab.org>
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

Tested on v7.4-rc6 (13781efe819f) with generic/475 and
MKFS_OPTIONS="-d dup -m dup", 3 iterations: no oops, hang or warning.
This is the btrfs_lookup_bio_sums() failure path in a repair read.
Without the patch, the same test oopses at address 0 in the first
iteration.

Tested-by: Torstein Eide <torsteine+linux@gmail.com>
