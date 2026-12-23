Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.63.252.55
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798035887;
	b=EEnY34bp706M6ZStchS57AvD+duzEDuAZUKiXmvZY+zbyOG0dvq3aQTMv346ADDHo04k
	 eLhxfNcklwTH7e8oBx32OhY0gZ48glpcyuL1uDFGq+HWaUzHxybBsZ1cfnDoSlkzOBxOf
	 KbjzPmN3BhIOC0BS6DCc5cUY+WGHykd3yy6ub11+pWJb0Slpz9O1SouS1U1OVs5SxJihR
	 +HDZw7STClzuaGulxg4D9j2AzqVpo+7jGbS6X0KReoYCMVP6mA8Oamdr8UIBXPmhsB3ay
	 S4SV2ws7X68TdlJzs5pDp0EDZqNea4c6/q8mUTSU9YIDzCsDt3dMU8C0Kko3KKfbaUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798035887;
	h=DMARC-Filter:DKIM-Signature:Received:To:Reply-To:From:Subject:
	 Message-ID:Date:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mq21Z420K9FWUPLmJUNIqguF3+ENPLU2KlX7+nP1Z3E=;
	b=IGO3rxhGbwSFwCnGfjMDJgJgOBt8wt+ndhoubKdVfjN7MnRe8H1JDoyU2FBUsgTdBoy7
	 AXVEcvkwQJoXVhrZzZEVkTpShLFycUCqSfk76HhwaB0ILT689FLuoU8sLSMYnX1O36wNo
	 cOZfpW4fVjLZ1Qf4CXx+EmqLBk/cA38kuqFMo+taaVCxF5cIPxt5xnnUZwX+HFU92m/WV
	 lQ285yBWm3vTozYfcaX3zbPgri8h3fzJDRxmwbafxjrnq6ySm1BFlhxCnhXNo43wTQnq/
	 PAh/hiWj0R1ojhayIuqNtOdhEaYnWHN/L8hmZWae4BQTb35znULaeppe92zZSwG/DYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=dirtcellar.net;
	spf=pass smtp.mailfrom=dirtcellar.net;
	dkim=pass header.d=dirtcellar.net header.i=@dirtcellar.net header.a=rsa-sha256 header.s=ds202612 header.b=IcHhNd59;
	arc=none smtp.remote-ip=194.63.252.55
Received: from smtp.domeneshop.no (smtp.domeneshop.no [194.63.252.55])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4B68606A31A
	for <linux-btrfs@vger.kernel.org>; Wed, 23 Dec 2026 14:24:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4B68606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=dirtcellar.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dirtcellar.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dirtcellar.net header.i=@dirtcellar.net header.a=rsa-sha256 header.s=ds202612 header.b=IcHhNd59
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=dirtcellar.net; s=ds202612; h=Content-Transfer-Encoding:Content-Type:
	MIME-Version:Date:Message-ID:Subject:From:Reply-To:To:From:Sender:Reply-To:
	Subject:Date:Message-ID:To:Cc:MIME-Version:Content-Type:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:
	References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:List-Post:
	List-Owner:List-Archive; bh=mq21Z420K9FWUPLmJUNIqguF3+ENPLU2KlX7+nP1Z3E=; b=I
	cHhNd59sO2WZsfYw/pxSPKiajN4gzt1JLfev4sB6k0l6iTc5RhrdwD4hA3LbuoJH774p2TwPlUc5P
	1D0Yswwhwd6Z7lCfJkcN84vF8a/U8CbOfWfoZvitZ6A7eenrZIeMbhJsB9aHtt5TBIrqiE8O72Rpn
	SweVE0MYpahtO8I8wzWx/MtY9ZH+1wQ6iU1384pmuNXCHJCI/bnN5TJtNVhgRHY8w2urFZujENgV8
	JDyGnPBfgLcXIE0o0OcwBmqNsNpeA2jT8Ugk9q0cIE1Ci4nTzG40lfcKEal4Lk5CoNz29acGadA/z
	rlnId23TmMkbfH1SE5oQD1h8mQa64aB6A==;
Received: from smtp
	by smtp.domeneshop.no with esmtpsa (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	id 1xgNGm-00HQZG-PY
	for linux-btrfs@vger.kernel.org;
	Wed, 23 Dec 2026 15:24:44 +0100
To: Btrfs BTRFS <linux-btrfs@vger.kernel.org>
Reply-To: waxhead@dirtcellar.net
From: waxhead <waxhead@dirtcellar.net>
Subject: BTRFS List of grievances 2026
Message-ID: <71cdb570-2b75-4d92-0233-1310fa0c78a6@dirtcellar.net>
Date: Wed, 23 Dec 2026 15:24:44 +0100
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:140.0) Gecko/20100101
 Firefox/140.0 SeaMonkey/2.53.25
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

For those that missed it, I am NOT a BTRFS developer, but a long time 
(since 2013) BTRFS user (and fan). While "just" an user, I have 
programmed in C for years, and my specialty is summoning segmentation 
failures.

I use BTRFS for nearly everything, and it has been an as good as trouble 
free experience for me so far, for almost 14 years now (not bad). 
Nothing is however perfect, and since the Festivus tradition of airing 
of grievances is upon us, I feel that I should be entitled to unload 
whatever I can before I loose my train of thought. (see this as a 
personal wish-list more than anything else).

(Note - this is more or less a follow up on my 2024 list of grievances, 
but somewhat smaller this time (it's a Festivus miracle) )

1. FS MANAGEMENT:
=================
Personally I feel that "everything" should be done as properties to a 
subvolume, and that mount options should be avoided where possible. For 
example compress-force is something I believe could be set as a property 
on the root subvolume (for the entire pool) instead of as a mount option.

Even compression, scrub, balance/convert, defrag or device add/remove is 
something I believe should be a property you set on the root subvolume. 
I.e. set and forget. If the filesystem succeed it could clear the 
property and set a complete/failure property (which would essentially 
make everything a background job).

As far as I know BTRFS was always supposed to support per. subvolume 
storage profiles etc, so imagine a future where you can add/remove 
devices to certain subvolumes and/or set weight for using disks assigned 
to the root subvolume perhaps, or set read policy etc, would it not make 
sense to do as much as possible by simply setting a flag for either the 
root subvolume (encompass everything) or a separate subvolume?

2. USE DEVICE ID's EVERYWHERE INSTEAD OF /dev/sdX:
==================================================
Actually a near non-issue for me, but I would still like to mention it.

3. THE ABILITY TO SET A LABEL FOR A DEVICE ID:
==============================================
I personally would really have loved to be able to set a 
label/description for device ID's.
For example ID1 = "Shelf01.r2.c4", "localdiskXYZ"

4. DEDUPLICATION SHOULD BE INTEGRATED IN BTRFS:
===============================================
It is probably mostly a psychological thing , but the fact that BTRFS 
does not offer a deduplication tool as part of btrfs progs generally 
raise the bar for trying to use it.
I think most BTRFS users are slightly above average concerned about data 
loss, and using a third party tool may be perfectly safe, but the thing 
is that it does not "feel" safe. How can I be sure that a third party 
tool gets properly tested and maintained? It would feel much better if 
BTRFS had it's own official tool.
And ref. my idea above of having everything be a propery - imagine how 
great it would be to simply set "btrfs property set /mnt deduplicate 
method maxram" or something like that. (Note: I am NOT saying that this 
is not the job of a configurable daemon running in userspace)

5. DEVICE STATS / ERROR REPORTING:
==================================
Running btrfs de st -T /mnt is great in theory, but for me completely 
unusable (and mostly unreadable)
I don't understand what errors are fixed (=not a concern) and what 
errors are unfixable (=accumulated corrupted data).
Nor do I get a list of subvolumes (or files) that may potentially be 
damaged which would help a lot for verifying against / restoring from 
backups.

6. ABILITY TO RESERVE SPACE SPACE:
==================================
Due to the way BTRFS works, a spare device makes little sense. It would 
be much better to assign spare space so that if a device fails (or start 
failiing) data could be replicated on other devices immediately

7. AUTOREJECT FAILING DEVICES:
==============================
Devices with high error count should be rejected or preferably set to a 
negative usage weight (less willing to use that device).

8. ABILITY TO MERGE/IMPORT EXISTING BTRFS FILESYSTEM AS A SUBVOLUME:
====================================================================
Your harddrives will adapt to service us. Resistance is futile.
In other words, adding existing btrfs harddrive(s) to a pool would have 
been nice if was possible.

9. EOF:
=======
PS! HAPPY FESTIVUS EVERYONE and THANKS FOR ALL THE GREAT WORK ON BTRFS!
