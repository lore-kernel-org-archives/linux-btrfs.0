Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798218118;
	b=mhFDxAc5N6E+RfmoQ7jQvlitEXvc8GSogahAII7oQWLYPhJ9NaeqwzFRDc49f+TbGTHv
	 sUPw19lDAdZc7h2CpmO7iSnrIWU/wpbo84oYPacpUArVYXTHQsfQmO0MC5AkbK/eExVVg
	 L0sZkFgYTX6gs28M11K4j5n7s3XFtVR+9Dnf5EeeoojOJUyVj3l9NSiV/G7joKINKFpOL
	 tZel7asWa0GHj7AeCIyWc2BCiJgcqOW640RUf3V2zYwtZBiRDicPq/mgdzptPg2ZmLqt6
	 porKNe5URiIZK/YGxPkL0HQ6kmc7zdzcJYoqDx7ZFek7Q5GKGmtsDd+DCkRLFMJu4Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798218118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=B9y24X+6NXxtQ2O3n//CAnIkPfNylLIMWpeBcMJaoZw=;
	b=FYUxYblnwsRb0B9DshT2XFeMTj/PJxNOhddTQqmE+iyY5r/DCsA7qIBnTrJq0+XAD6/2
	 u3AK8iy+D2b6iQxEtd9EGqvQ7DD28/Uc3tRTWjZ5gZ3By+81mAZY9vdNrdsS6/wPh6Q5E
	 g8oE1JRHpNM6hOtRE2hB8WHpAK1psZ7tP7xP+6riqSqZMbeOfGC2Qu8R36g8WfIPVKMeQ
	 ZXtKvkXmaGqMBpe99NLI1FHDJpjUe+NZ7bKO9b+ioBvL2jfAQgYSxsxKdTAGPA98MPWBq
	 4012BRh7SDAJJN49x/CY22l4pK/E35xSg0oPWdQqByDRIFTK1H+oLVIMysy5JqE5TZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClKZwWNj;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E8BA606A31A
	for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 17:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E8BA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ClKZwWNj
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f151f8c807so1142736f8f.3
        for <linux-btrfs@vger.kernel.org>; Fri, 25 Dec 2026 09:01:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798218116; x=1798822916; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=B9y24X+6NXxtQ2O3n//CAnIkPfNylLIMWpeBcMJaoZw=;
        b=ClKZwWNjDt+20gihxWj/4dGa1oakP6ekAnUE7dNYqlI/aKvDYfIIWvl2l2cUYB0YYx
         5Cgj1VkPxLA/yWP/FULfG4IgYLsWE6Fb+NmeY13+VdC8YA12VZxBtbXs+1WckvxdzhHz
         5RX0f45KvkrcR1E7bY+4q9SFRWf8UxS8Vq4PPyWcIDNMRyh9kdVP6I6uND8L0FTxkbPf
         dvuMPlfeQGl8DkUFdYqx/A2emaSC7TnFVedJo1KBmPE9ZMCHTUG8n8cyNFGl+aHRDEDK
         P8aMFDD0QXTphrywAE/H3a+pW4bYLNZyfhQBL2vH49x8JkRVH76oeCLhBtRcoUnF8pt4
         W0HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798218116; x=1798822916;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9y24X+6NXxtQ2O3n//CAnIkPfNylLIMWpeBcMJaoZw=;
        b=BQzbvsYtyLh/Nwdrc5HeFnx+Pn+r0k8/+86zLLdkw+fExjtzWBKRTlcm+sBY9Swo6/
         rFXPAjjAfr8x6kO1HBPgvY4/29VJSB/Hh5bT0QAD9kaoMWdo7Bs/0hgyiDPlTDzrWwRd
         ZepJBr2C1SOOSPqB9t4nWBd3HghZ0h002AFGjoS6uEGFnVbDPiB7WQcx5Z5oY4T7SGdP
         xbi7Ci1C5gm60RT1oYOwOX4kAT63V+iq6z0s0jX5KCzjwRgL0dE9ca87ilhPHgszkloj
         EBt+iILEy+J1rtz5AyyfAiC7z0x0tGQcFfk9saebwQ4M7TWp60QCP4FqklXhhFVcP001
         6HaQ==
X-Gm-Message-State: AB4q+uHiGuXFsPkjtnLd/vppFMkaxOcbbggbpMyPwMwasQS8hbQxZiOi
	lQbeRcSP9d/sLaJzxYaPym3PHP1a9anFu4ShrzY7XU+kNVAQ7I+mrQj2TURwgw==
X-Gm-Gg: AZFdTZdnwOohmMHlUf4N81sDp0PjVmxwy0WiXbRRBIelnSU+kWzYrvbOInBF8xkQ04L
	5IS1HRmnjubxJMAEck8VwLn7EYO7qrQWVYiVmmE7Ab/f6+WDZMdNQ9wLDYAyUds4x1Afdm/vbA7
	nQDNpocsGpfC3ahTNSMVyAApduYYUZiskQpKhOD9hx0y8E05Emv0/5F3ed8NKzMjgP7XQTZH6SV
	gW9qdHLtsrn/jAElKoMDfAhkYg4kJqfNt+HEqcQVICi9yfrDGkWo4wELvZeq6okcxbAv/aCkHIl
	ZvB13h2gP3SdYINoGNkRRvhneT/FlB7YP7GqmG2fuzklQOyKwtIIBGK/Z0GXty5+1E3dfZvCYXM
	izc9fY50NAsWDlcAZZP0lKGnEa3lNBgN2f8o9PqtIlJtC3nQYfgn5pUU+PaYSGSssqIYnBVW7iz
	kyQ8j9L550LPgN97SMh0vHP8DuarKPGLEx5ptzQx5ZNLSCe7FLWjf0U+rXSETwXECB62R1VMYgP
	OriHEgKerbZYBubakYf0tVDX0MjWteMgRk24h2R1FPWJjsA+MCPqYyOF7zrxyXCflWhEYVj1PP6
	lOSjfEIE4d7zUZYr/KTo11M+dBCKlSHuls/JfRdB68FhPmP2ik4l+Xt1CnM6/VHIfFAuHM0IOzT
	FKtL0yEsJklfE3LEG6dzxm0QpvJVB8b2TX9QRinS3og==
X-Received: by 2002:a05:6000:4549:b0:4f1:4d43:28fa with SMTP id ffacd0b85a97d-4f14d432a7fmr6348286f8f.16.1798218116318;
        Fri, 25 Dec 2026 09:01:56 -0800 (PST)
Received: from Arbeitszimmer ([2001:9e8:db27:1200:9ca3:21a8:6f8d:2bec])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef133a58cesm44148695f8f.17.2026.12.25.09.01.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 09:01:55 -0800 (PST)
From: Christoph Berliner <caberliner@gmail.com>
To: linux-btrfs@vger.kernel.org
Cc: Qu Wenruo <wqu@suse.com>
Subject: [PATCH 0/3] btrfs: scrub: do not write bad data or parity
Date: Fri, 25 Dec 2026 18:01:51 +0100
Message-ID: <20261225170154.784839-1-caberliner@gmail.com>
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

these are three small fixes for cases where scrub or replace writes
something it should not:

Patch 1: one unreadable sector makes scrub overwrite the good sectors
         around it, if they have no checksum and the other mirror is stale.
         This affects all profiles with a second copy, not only RAID56.
Patch 2: "btrfs replace start -r" can write a wrong P, because it rebuilds
         healthy data stripes from the device it should avoid.
Patch 3: a read-only scrub writes P/Q.

Patches 1 and 2 only matter for sectors without a checksum. They cannot tell
which mirror is stale, they only avoid spreading the stale data.

Each patch has a reproducer in its message. I also have a small fstest for
each of them, and will send them after the patches are merged.

Based on for-next.

Christoph Berliner (3):
  btrfs: scrub: do not overwrite good sectors without a checksum
  btrfs: scrub: do not rebuild healthy data stripes for replace -r
  btrfs: scrub: do not write P/Q in a read-only scrub

 fs/btrfs/raid56.c | 11 ++++++-
 fs/btrfs/raid56.h |  3 +-
 fs/btrfs/scrub.c  | 87 +++++++++++++++++++++++++++++++++++++++++++++++++------
 3 files changed, 90 insertions(+), 11 deletions(-)
