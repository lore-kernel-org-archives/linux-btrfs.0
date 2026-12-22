Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962604;
	b=JzTL9RtljbxsidmLzxWNer/PVDo5EN76m1Lm9EZiKp2WGKfgp/qhgWH3lvGSdr7M4vH7
	 DTmd/qtiVcY/CTDcKZTBYgec3Giv7hu+i8jvQWwWrdf9JJ9UaNRWxno17P1cHMCaDVsCh
	 XpYGHPBK5hIT2uCf4H7e4JJ1Z9ejewPOHePOYk0gdjoqEyVs0CiVGJYFnWJ43VCSv2bp3
	 8P5TMSieNLz7ZSTLvu/0BJWcWmy9fSo6rJu9zlbQ+fgYDokfH2aDJglVukNADAHHwzdat
	 u8ItI69Xrt+b1ZoSlKaIh90HSbPK3208FCewix1y4UE3+3Ouc9jeQG8U85crpWb9M4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962604;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=hmoHUyJbrk1HCFctuDDChCjmRcZN9+7WDyXDierYu0I=;
	b=EwvCbwgcuf53UyAzP/HZTK1fpmLgudEND1OPg5mmQN4WTRXITauscTPdaPKD3CgrjW4q
	 KXt87S4UY+eefICFi9wsZmakEYCM4/AntyG+idh9hvCdJAqA13KsOGvcHAP6QlR8siUx+
	 bLQL9RHx85wwGGEy3b9rv685XvMveT9GtGceNlucXZ8ZvJq6A8MNJfCQOigQpjPoWyUtV
	 Mk45Y8i4yW/c6Sy4ecUR5+KDLF3LitZb6jEpYoTFgyKaUutP0Ta+8r3ryf5kSwCIgZ20j
	 PDtNefNgrrJvCFOJonFnx0QwiQwFn643IuMyPRJQnbjItVyd5pFfQuse1C8kIsoO+5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WN+e+Ncq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AD80606A689;
	Tue, 22 Dec 2026 18:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WN+e+Ncq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77DCE1F00AEB;
	Tue, 22 Dec 2026 18:03:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797962604;
	bh=hmoHUyJbrk1HCFctuDDChCjmRcZN9+7WDyXDierYu0I=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=WN+e+NcqEvuL2VhfE0ewT5Q8Gm6jbFEFg3VAOQqxxYAOzHb8k9/56RLVD15xJ6F2L
	 yB9KDj6gSr7aRChhmyKhb4et37r322AS8k2NkO2ueVvE8cFbz1vOzOuo+T1WvPaVZ0
	 7D0KSjcDD7vBQfOxlh3o3lWmQ7Z4Z+l0VMWtQT2LrhtMSClHKKpmCt1eiiDgsVUA6O
	 1OouevJ18fAjAkQCuRBhOWqrRJ2aB2P5zT6USa8JOMaLa5aN2rmUBWn/QeKRmTeQru
	 N4nSO34wwKQXGG0rxKaumhjEup5+I/V5MVWol/KKsK9KsqP5EAdQGGLBK+lw8bLsV6
	 5aIpfSoFElCMA==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 6FB033808236;
	Tue, 22 Dec 2026 18:03:24 +0000 (UTC)
Subject: Re: [GIT PULL] Btrfs updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <cover.1797662440.git.dsterba@suse.com>
References: <cover.1797662440.git.dsterba@suse.com>
X-PR-Tracked-List-Id: <linux-btrfs.vger.kernel.org>
X-PR-Tracked-Message-Id: <cover.1797662440.git.dsterba@suse.com>
X-PR-Tracked-Remote: git://git.kernel.org/pub/scm/linux/kernel/git/kdave/linux.git tags/for-7.5-tag
X-PR-Tracked-Commit-Id: c14c62ee82a2099816364c55cb3567172f1ccdf1
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 66a86e9471ea8210bdf562791c94d171bd48e179
Message-Id: <179796260294.1050280.2929309502356197317.pr-tracker-bot@kernel.org>
Date: Tue, 22 Dec 2026 18:03:22 +0000
To: David Sterba <dsterba@suse.com>
Cc: torvalds@linux-foundation.org, David Sterba <dsterba@suse.com>, linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Sat, 19 Dec 2026 07:54:42 +0100:

> git://git.kernel.org/pub/scm/linux/kernel/git/kdave/linux.git tags/for-7.5-tag

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/66a86e9471ea8210bdf562791c94d171bd48e179

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
