Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796496724;
	b=zoJVhQmCdZv8yxRj0iNd9km91gys0cD6hXHWnfm8sfwmjN6/ucyeW4EQczpJIZchKJUs
	 La/HZKSaiurXegl23BkSu3O8TLYr3Sd6j0v/I5KyWitZx6clSXegxIUovYZYbnCvte+hq
	 cZnIgJW7G30GJoV7xcHvbHDc6tTTCZHUQPpTui7KdHvx56cOVjaEaOgMHM4Zg4YHK/UzX
	 mwo+S0RIxn21zJMlYglW+PiKBkjZd9FmcOzoXmhPEKxNP3JYMkZDOdlION2VmdTxwR+ke
	 3s4HT9QAdnygt6GSk5nh12GvOY2rfQYQC7tJZT4o+k7LfSrMfdeD1tx69A3misiuhhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796496724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=uF5WXYq6trjiqp1TO78m+66qsI6z0lahr5324zT/jik=;
	b=SsihtSmYqntZp4gyl53D+NcayTvmN/rS7O2dz8XemOYbXtpHUabIg7kW6+n7gIO6wyWM
	 5e5MKlm45sJzUT153zh93il4qKj+2D5d+L+7HQmuhbAWAMNPcbSYCqEKbBJXxMhVxhWzL
	 WHTWd9XXyq1rduw4i3DMmeE8yAXlKAUEjUHkmW6nV0SMfUADG/x7A2j1Ysc4j1sLGwP6N
	 iA+2dLCrAa8mflw5wyrdKxjtSXSTECScVjgfGitIPT4Kclk3VH5lLJ/QBmOXMbxwJQTTr
	 K8Kwu4JjNKf7SUbljLSfGr64S6ZNK5hTWiq2PsBItZZ1qONKgfe4EAQocvi2ivKlE3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REEWDI96;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA4DF606A683
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 18:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA4DF606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=REEWDI96
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ad76c01c1so2200574eaf.3
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 10:52:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796496723; x=1797101523; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uF5WXYq6trjiqp1TO78m+66qsI6z0lahr5324zT/jik=;
        b=REEWDI96kxjJ55DXhs1TxeUxQQTptEXaA8VIDR3xsTNfCKjiVxEREZgzwzl2JkkGGO
         XAfbS6CaaFU246aPufn1Xu0QCZwCLeu+tua+fUIqv9fVp16i1/oWxZLVi40BIygYPay2
         84lP4Q9fxsx+K6h1EbUXn1AAcrEl/LqSGVyCZ3c5NDt0FCS66yf0FtvB/8c+ZaMX2/SE
         mdkOi723tZsvwC8dV/bzAnWgKUBSReKnpfJVaM08gXex9WCtA13Qj6irKqcEt+gET9OO
         qtE84yIEvS7vBIKDgnabHPa7HEsYi+x23uBVd2pkeAriTK6AVcTjdnaAv62F0We+W44O
         x6nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796496723; x=1797101523;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uF5WXYq6trjiqp1TO78m+66qsI6z0lahr5324zT/jik=;
        b=ts/vqmiOZVsOK3FAuLwynCMxLg6sM00l4txaMTy1YNAsr48aACVYnuU1tSZkCdqtFf
         KKAY783W+Tid1nLpQGjegoYyOo7Th8SCzqr+u0EAS+zVrhSipsLF6uJLTKZ118ahXGBV
         G+jUmy6VpVc9UrwRz1fUJL893woI27taUPC4xszlfGChOgLvB3OViCUSRP7KT+/gNBEO
         e8y5Yaow2S2wLWO6utavxlT1d1gMh7SCZKz8hkHFRAJ9KhU6f4AzxD1ovaEDZzuGEj2c
         t1afLEKiGZKxHfN963NTxNKc0pKipjiBUAohZtoRUpSLIVUauwr1SDaPPLqjdeVZnHK9
         kagA==
X-Forwarded-Encrypted: i=1; AL+hErFqn5IQtvlojGNucxuj9rweMq84zIZmvE9x3KFTG910hxz+Ap01VsUWp5icwJqnshP9V+j6ili1Ih9s1g==@vger.kernel.org
X-Gm-Message-State: APuU4Z/oRM17zA2ZtQKewtkZ67Vh6a9Ystg7lzVx2el6i/Qe6wzwXdfN
	a6tRM6sGr3QRIyte52v9h+JyLpbvd6DG4j9XvfAZ/EkGrr7NnNB449AjNtcRx0Ur1NCBWGZMfYo
	us5vHmUVgDGSJAGnN+5zG+3K3NslC/A==
X-Received: from jagv8.prod.google.com ([2002:a05:6638:88c8:b0:622:aa5b:328d])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a70b:10b0:703:4766:16c with SMTP id 006d021491bc7-71bf1ad7213mr3645335eaf.1.1796496722562;
 Sat, 05 Dec 2026 10:52:02 -0800 (PST)
Date: Sat,  5 Dec 2026 18:52:01 +0000
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205185201.683134-1-zhenwenliang@google.com>
Subject: Request to backport 1b934cad5c0e ("btrfs: fix barrier usage in
 btrfs_record_root_in_trans()") to 6.18.y
From: Zhenwen Liang <zhenwenliang@google.com>
To: stable@vger.kernel.org
Cc: Filipe Manana <fdmanana@suse.com>, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, 
	linux-btrfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

Please consider backporting this upstream commit to 6.18.y:

  1b934cad5c0e ("btrfs: fix barrier usage in btrfs_record_root_in_trans()")

It fixes the order of the reader's checks in
btrfs_record_root_in_trans(): the reader can see
BTRFS_ROOT_IN_TRANS_SETUP clear before it reads the root's last_trans,
and then return without waiting for the writer to finish the root
setup (btrfs_init_reloc_root()). 6.18.66 does not have the commit, and
it applies cleanly.

The issue was found in 6.18.y with the help of a formal analysis tool we
are developing that uses AI assistance; I have reviewed the analysis.

Thanks,
Zhenwen
