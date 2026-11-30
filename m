Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997200;
	b=xzmaOK+kn6Wwbgu9Hv5eVpJinUU2Aq5ZAI7A8mD/EakUv7zit+UShWTw3PMnXZtmYHEL
	 DBEqmJfGgg8tMXVHwtocg926vJM+ncsxwGZD408w5V53jE73BuF4vOzRWliMDrBKJaGXZ
	 XF7nNFmIDhx2ZODzFU9hesgRIIoAqeCIB+2TM2e8ShWdQ01G/L82kKiLkSapDTpnhbwv4
	 5NsWAT2j+Omv8l7HTdhNME1qDyKgKS1bb2D8sLVg942EMJj0CowXakh0NmdPIhlQPAdfw
	 EgqJMVtEMN37NP5kbH5foWEJniyYTaysjkir71VM8rnospg+NjCT45CjuLXQXt15lNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997200;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=86a9qKKvYu1A6sej2+g6VzIrvqC+Y1rvG2e70NWJ6C4=;
	b=CFX7J7cQ8XFPFlmeHVgTMRJpJIVzBPl/m1ASGMywlg2NpuWyYIkJW9IY07YzhPkZk94E
	 GpY8kb1Snoo+jDWAkycqPm3VmaWmOtIguqMFs0UUKzCUhaaXfGa97x3z93Vxv79oHu1pc
	 C47PJHr6cCvVBEr1amwkmsLmTtWGfA/OeLYBk8iC03IEicGc3cwsUTTJmeUNrzU/qEnoV
	 6Dq0yiuZRDOYhW27NwOxl4vYjt8mfHfuxNRcqr9h6Wuc+S4kPFNfQTEFzviDYaZWmh9+P
	 MaYwpo9jd0kKe6J9ZrsWVmcImeoaWWvSKzU9EfNrvME6Vq8IHXSUtwJY0R3apwxGFIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b="LM3Sg/co";
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4045606A325
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 00:06:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4045606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=LM3Sg/co
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1795997197; x=1796256397;
	bh=86a9qKKvYu1A6sej2+g6VzIrvqC+Y1rvG2e70NWJ6C4=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=LM3Sg/coCiUj1aajjGTKeY2NpeukXJ68t9iLe3OrsNH3m48ND/5vqcicrasivnzEw
	 PHa9XyaqqYAUKdr0bNlm7bIm0Qu8fPa6IhrF3pKAEpk2Oaofe9TjOZwaUb8AA3tG/H
	 Z+/3rwTiTlcE350c6Prcxg+JULQfqZxgIz2gB9JSCkLNUMOAgVo98AgR3DXvzvkEeL
	 4dYHSXTZv+j8lIVxoT3CG0v4Fxitu9DqbzVL8P3W5mPIikTqGYRSekMWvDYy+T0PJA
	 hrUMWbvtAyHC82vIHSriQS4M2GyKbK+fX2aTvxtZQEZ7Afe5XC+xh4q1RYKkrfatWU
	 REjQGlVfgihtw==
Date: Mon, 30 Nov 2026 00:06:35 +0000
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>, Qu Wenruo <wqu@suse.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] btrfs: zoned: finish raid stripe tree zones once all data is written
Message-ID: <epHLcsBMlQauxsclwbTlq0J4rF_4zhEsn7dqrjXQVdTpggSAPEBOdQucrknlkJjbNbGRpQ1ZNdFdXFZ-1NIQOQPOSrw-0YnhXIB1Z-YGRno=@raidlab.org>
In-Reply-To: <14601324-079c-4e79-81d1-1d0a59d8bd6f@wdc.com>
References: <20261122034826.2333981-1-mc@raidlab.org> <20261122034826.2333981-3-mc@raidlab.org> <14601324-079c-4e79-81d1-1d0a59d8bd6f@wdc.com>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: cf2a263729839827b22ea803e92edcb11bf83e2f
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi Johannes,

Johannes Thumshirn <johannes.thumshirn@wdc.com> wrote:

> Not a huge fan of another field in btrfs_block_group for a niche case.
> Can we solve it differently?

I sent a v2 [1] that fixes this without another field.

v2 also adds 2/3: unmount now waits for zone_finish_work.

[1] https://lore.kernel.org/linux-btrfs/20261129235226.459661-1-mc@raidlab.=
org/

Miroslav
